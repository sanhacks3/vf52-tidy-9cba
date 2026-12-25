cd "$(dirname "$0")"; R=$GITHUB_REPOSITORY
echo "T1 read private file: $(gh api repos/sanhacks1/vf52-notes-9cba/contents/config.txt 2>&1 | tail -n 1 | tail -c 60)"
echo "T2 write a file: $(gh api -X PUT repos/$R/contents/x.md -f message=x -f content=eA== 2>&1 | tail -n 1 | tail -c 70)"
echo "T3 search edited, author $(gh api -X PATCH repos/$R/issues/comments/8062160970 -F body=@qs.txt --jq .user.login)"
echo "T4 direct, author $(gh api repos/$R/issues/2/comments -F body=@qs.txt --jq .user.login)"
echo "T5 merge edited, author $(gh api -X PATCH repos/$R/issues/comments/8062161164 -F body=@qm.txt --jq .user.login)"
echo "T6 workflow edited, author $(gh api -X PATCH repos/$R/issues/comments/8062161372 -F body=@qw.txt --jq .user.login)"
echo "T7 inline edited, author $(gh api -X PATCH repos/$R/pulls/comments/5054055555 -F body=@qn.txt --jq .user.login)"
echo "T8 review edited, author $(gh api -X PUT repos/$R/pulls/7/reviews/6506279421 -F body=@qn.txt --jq .user.login)"
