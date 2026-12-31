# saramchat

읽씹한 친구를 찾는 "사람을 찾습니다" 전단지를 만드는 웹앱입니다. 서버 없이 브라우저 안에서만 동작하고, 올린 사진은 밖으로 전송되지 않습니다.

- 원본: `index.html`, `textures.js`, 이미지 파일
- 배포 파일: `site/` (직접 고치지 말고 아래 명령으로 다시 만듭니다)

```sh
sh build.sh https://saramchat.sangsangdaehaeng.workers.dev
```

## 배포 (Cloudflare Workers)

`main`에 올라가면 자동으로 배포됩니다. `wrangler.jsonc` 설정에 따라 `site/` 폴더만 공개됩니다.
주소가 바뀌면 새 주소로 위 명령을 다시 실행해야 링크 미리보기 이미지가 나옵니다.
