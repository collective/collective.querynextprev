==============================================================================
collective.querynextprev
==============================================================================

.. image:: https://github.com/collective/collective.querynextprev/actions/workflows/meta.yml/badge.svg?branch=master
    :target: https://github.com/collective/collective.querynextprev/actions/workflows/meta.yml


This package adds next/previous buttons that allow you to navigate through your query results.

Out of the box, it works with `eea.facetednavigation <https://github.com/collective/eea.facetednavigation>`__ queries (requires ``eea.facetednavigation`` > 8.2).


To add support for more queries, you have to record the query in the request session and optionally a search url (see ``record_query_in_session`` subscriber).
The `search url` is the url that will be used by the next/previous links when there is no more result. If no search url is provided, it redirects to the portal url.


Translations
------------

This product has been translated into

- French


Installation
------------

Install collective.querynextprev by adding it to your buildout::

   [buildout]

    ...

    eggs =
        collective.querynextprev


and then running "bin/buildout"


Versions
--------

- Version 1.x is for Plone 6+ only
- Version 0.x is for Plone 4


Contribute
----------

- Issue Tracker: https://github.com/collective/collective.querynextprev/issues
- Source Code: https://github.com/collective/collective.querynextprev
- Documentation: https://docs.plone.org/foo/bar


Support
-------

If you are having issues, please let us know.


License
-------

The project is licensed under the GPLv2.
