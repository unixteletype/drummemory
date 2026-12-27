set -eu
test -s "$1/index.html"
grep -Fq 'rel="canonical" href="https://www.drummemory.com/"' "$1/index.html"
grep -Fxq 'Sitemap: https://www.drummemory.com/sitemap.xml' "$1/robots.txt"
grep -Fq '<loc>https://www.drummemory.com/</loc>' "$1/sitemap.xml"
