const test = require('node:test');
const assert = require('node:assert/strict');

const {
  calculateContributionsByYear,
  calculateThisYearContributions,
} = require('../../netlify/functions/github-stats');

test('contributions are grouped by year and zero-year entries are excluded', async () => {
  const result = await calculateContributionsByYear({
    allContributionDays: [
      { date: '2024-01-01', contributionCount: 2 },
      { date: '2024-02-01', contributionCount: 3 },
      { date: '2025-01-01', contributionCount: 0 },
      { date: '2023-01-01', contributionCount: 1 },
    ],
  });

  assert.deepEqual(result, { 2024: 5, 2023: 1 });
});

test('current-year contributions return zero when the year is absent', async () => {
  const currentYear = new Date().getFullYear();
  assert.equal(await calculateThisYearContributions({}), 0);
  assert.equal(
    await calculateThisYearContributions({ [currentYear]: 42 }),
    42
  );
});
