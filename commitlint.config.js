module.exports = {
  extends: ['@commitlint/config-conventional'],
  rules: {
    // Allowed types for this project
    'type-enum': [
      2,
      'always',
      [
        'feat',     // new capability
        'fix',      // bug fix
        'refactor', // code change without behaviour change
        'docs',     // documentation only
        'chore',    // dep bumps, formatting, tooling
        'ci',       // changes in .github/workflows or pre-commit
        'test',     // test-only changes
        'build',    // Dockerfile, Makefile, Helm packaging
        'perf',     // performance improvement
        'revert',   // revert a previous commit
      ],
    ],
    'subject-case': [2, 'always', 'lower-case'],
    'subject-max-length': [2, 'always', 72],
    'body-max-line-length': [1, 'always', 100],
  },
};
