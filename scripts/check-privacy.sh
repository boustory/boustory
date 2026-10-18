#!/usr/bin/env bash  
set -uo pipefail  
fail=0

# 1. no metadata in photos  
for f in $(git ls-files --cached --others --exclude-standard -- '*.jpg'); do  
  meta=$(exiftool -s3 -GPS:all -Make -Model -SerialNumber -Artist -Copyright -OwnerName "$f")  
  if [ -n "$meta" ]; then echo "METADATA in $f"; fail=1; fi  
done

# 2. commit identities  
pattern='^[0-9]+\+boustory@users\.noreply\.github\.com$'  
email=$(git config user.email)  
[[ $email =~ $pattern ]] || { echo "user.email is not the noreply address"; fail=1; }  
bad=$({ git log --format='%ae%n%ce' 2>/dev/null || true; } | sort -u | grep -v -E "$pattern|^\$" || true)  
[ -z "$bad" ] || { echo "Commits with other emails: $bad"; fail=1; }

# 3. personal terms in tracked and new files  
if [ -f .privacy-terms ]; then  
  if git grep -n -i -F -f .privacy-terms --untracked --exclude-standard; then  
    echo "PERSONAL TERMS found"; fail=1  
  fi  
else  
  echo "Warning: .privacy-terms missing, term check skipped"  
fi

[ "$fail" -eq 0 ] && echo "Privacy check passed" || exit 1  
