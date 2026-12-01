Changelog
=========


1.1 (unreleased)
----------------

- Nothing changed yet.


1.0 (2026-12-01)
----------------

- Migrated to Plone 6.2 / Python 3, based on the work started by @laulaz on
  `python3`: Plone 6.1 / 6.2 support (sessions through collective.beaker),
  Plone 4 dropped.
  [laulaz, chris-adam]
- Added plone.meta configuration (tox, pre-commit, GitHub Actions).
  [chris-adam]
- Switched to PEP 420 native namespace packages.
  [chris-adam]
- Dropped support for Plone versions below 6.2.
  [chris-adam]
- Dropped support for Python 3.10.
  [chris-adam]


0.6 (2019-09-20)
----------------

- Fix this package in combination with collective.solr when filters on
  dates are used
  [mpeeters]


0.5 (2017-11-20)
----------------

- Remove useless keys from faceted query ('facet.field', 'b_size', 'b_start').
  [sgeulette]

0.4 (2016-05-23)
----------------

- Add in registry a maxresults parameter to avoid rendering viewlet when query returns too many results.
  Performance optimization.
  [sgeulette]

0.3 (2016-01-26)
----------------

- Corrected failing tests of previous release.
  [sgeulette]

0.2 (2016-01-26)
----------------

- Query can contain utf-8 chars.
  [sgeulette]

0.1 (2015-11-24)
----------------

- Initial release.
  [cedricmessiant]
