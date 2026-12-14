module.exports = {
  extends: ['@commitlint/config-conventional'],
  // The bump workflow commits as the release App, whose Signed-off-by line is
  // 113 characters, over body-max-line-length's 100. Its subject is fixed by
  // .github/workflows/bump.yml, so exempt exactly that commit.
  ignores: [(m) => /^chore\([a-z0-9-]+\): update to v?\d+\.\d+\.\d+/.test(m)],
};
