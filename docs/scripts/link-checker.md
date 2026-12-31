# Link checker

## Use case

- Generate a list of paths on the old website
- Generate a file mapping old paths to new paths, eg. in a format suitable for [Netlify](https://docs.netlify.com/manage/routing/redirects/overview/).
- Ensure that new paths point to a valid page


## Extract all the links from the old site

``` sh
katana -u https://example.com/ -d 10 -fs fqdn -o links.txt
```

`-u https://example.com/`
: The old website to crawl

`-d 10`
: Controls the maximum depth

`-fs fqdn`
: Restricts crawling to the fully-qualified domain name

`-o links.txt`
: Output file


## Create the `_redirects` file

Use your favorite tool to create a file in the form:

```
/old/path1.html  /new/path1/
/old/path2.html  /new/path2/
```


## Check the links

``` python
import sys
from urllib.parse import urljoin

import requests


def load_redirects_from_file(fp):
    for line in fp:
        if line.startswith("#"):
            continue
        if not line.strip():
            continue
        src, dst = line.strip().split()
        yield (src, dst)


def main():
    try:
        newsite = sys.argv[1]
        redirects_file = sys.argv[2]
    except IndexError:
        print("Usage: linkcheck.py <base-url> <redirects-file>")
        sys.exit(1)

    with open(redirects_file) as fp:
        redirects = list(load_redirects_from_file(fp))

    totcount = len(redirects)
    okcount = 0
    errcount = 0
    for _, new in redirects:
        url = urljoin(newsite, new)
        resp = requests.get(url)
        if resp.ok:
            okcount += 1
        else:
            errcount += 1
            print(f"[{resp.status_code}] {new}")

    errpc = errcount / totcount
    print(f"Checked {totcount} links: OK={okcount} ERR={errcount} ({errpc * 100:.1f}%)")


if __name__ == "__main__":
    main()
```

## Example usage

``` sh
python linkcheck.py http://example.com ./_redirects
```
