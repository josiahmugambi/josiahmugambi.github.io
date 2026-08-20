#!/bin/sh
set -eu

public_dir="${1:-public}"
required="CNAME 404.html 404/index.html sitemap.xml robots.txt rss/index.html page/2/index.html page/4/index.html author/josiah/index.html"

for path in $required; do
  test -f "$public_dir/$path" || { echo "Missing $path" >&2; exit 1; }
done

post_count="$(find content/posts -type f | wc -l | tr -d ' ')"
image_count="$(find static/content/images -type f | wc -l | tr -d ' ')"
tag_count="$(find "$public_dir/tag" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')"

test "$post_count" -ge 34
test "$image_count" -ge 43
test "$tag_count" -ge 6
test "$(grep -o '<item>' "$public_dir/rss/index.html" | wc -l | tr -d ' ')" = "20"

if grep -R -E '#Import|Import 2023' content >/dev/null; then
  echo "Internal Ghost import tag leaked into content" >&2
  exit 1
fi

echo "Validated: $post_count posts, $tag_count public tags, $image_count published images, RSS, sitemap, pagination, CNAME, author archive, and 404 routes."
