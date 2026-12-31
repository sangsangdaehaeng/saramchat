#!/bin/sh
# 사용법: sh build.sh https://내주소   → site/ 폴더가 배포할 파일 전부입니다.
# 주소는 링크 미리보기 이미지에 필요합니다(카톡 등은 전체 주소만 읽음).
set -e
cd "$(dirname "$0")"; U="${1%/}"; [ -n "$U" ] || { echo "주소를 넣어주세요"; exit 1; }
mkdir -p site; cp textures.js og.jpg icon.svg icon-180.png site/
python3 - "$U" <<'P'
import re,sys
u=sys.argv[1];s=open('index.html').read()
t,d='읽씹한 친구를 찾습니다','읽고도 답장 없는 친구, 전단지로 찾아보세요.'
s=re.sub(r'<meta name="claude:search"[^>]*>\n',f'''<meta name="description" content="{d}">
<link rel="canonical" href="{u}/">
<link rel="icon" href="icon.svg" type="image/svg+xml">
<link rel="apple-touch-icon" href="icon-180.png">
<meta name="theme-color" content="#5b3229">
<meta property="og:type" content="website">
<meta property="og:locale" content="ko_KR">
<meta property="og:url" content="{u}/">
<meta property="og:title" content="{t}">
<meta property="og:description" content="{d}">
<meta property="og:image" content="{u}/og.jpg">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">
''',s)
open('site/index.html','w').write(s)
# connect-src 'none': 올린 사진을 페이지가 밖으로 보낼 수 없게 막음. 통계를 붙일 때는 여기도 고쳐야 함
open('site/_headers','w').write("""/*
  Content-Security-Policy: default-src 'none'; script-src 'self' 'unsafe-inline'; style-src 'unsafe-inline' https://fonts.googleapis.com; font-src https://fonts.gstatic.com; img-src 'self' data: blob:; connect-src 'none'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'
  X-Content-Type-Options: nosniff
  Referrer-Policy: no-referrer
""")
P
echo "site/ 완성: $U"
