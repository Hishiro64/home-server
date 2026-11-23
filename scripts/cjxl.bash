start=$(date +%s)

for f in *.jpg; do
  echo "Processing $f..."
  cjxl "$f" "$f.jxl" -d 0.0 -e 10 -I 100 -g 3 -E 11
done

end=$(date +%s)
elapsed=$((end - start))
echo "Total time: ${elapsed} seconds"

