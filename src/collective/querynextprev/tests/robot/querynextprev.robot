*** Settings ***
Documentation  collective.querynextprev keywords.
...            Fixture (testing.create_search_pages): faceted folder "search-pages" listing Page 1, Page 2, Page 3.
...            Selectors: eea.facetednavigation and this package.
Resource  plone/app/robotframework/keywords.robot
Resource  plone/app/robotframework/selenium.robot
Library  Remote  ${PLONE_URL}/RobotRemote


*** Variables ***
${RESULTS}  css=#faceted-results
${NEXT}  css=#querynextprev-navigation #query-nextprev-next
${PREVIOUS}  css=#querynextprev-navigation #query-nextprev-prev


*** Keywords ***
Open a manager browser
    Open test browser
    Set window size  1280  2000
    Enable autologin as  Manager

The content title is
    [Arguments]  ${title}
    Wait until element contains  css=#content header h1  ${title}

Click the faceted result
    [Documentation]  eea.facetednavigation preview card: title in h5, link "Read more"
    [Arguments]  ${title}
    Click element  xpath=//*[@id="faceted-results"]//*[contains(@class, "card-body")][h5[normalize-space()="${title}"]]//a

Search the pages
    Go to  ${PLONE_URL}/search-pages
    Wait until page contains element  ${RESULTS}
    Wait until element is not visible  css=.faceted-lock-overlay
    Wait until page contains element  ${RESULTS} a

Open the result
    [Arguments]  ${title}
    Click the faceted result  ${title}
    The content title is  ${title}

Go to the next item
    Click element  ${NEXT}

Go to the previous item
    Click element  ${PREVIOUS}

The navigation links are
    [Documentation]  shown or hidden (argument names differ from the case-insensitive selector variables)
    [Arguments]  ${previous_link}  ${next_link}
    Run keyword if  '${previous_link}' == 'shown'  Page should contain element  ${PREVIOUS}
    ...  ELSE  Page should not contain element  ${PREVIOUS}
    Run keyword if  '${next_link}' == 'shown'  Page should contain element  ${NEXT}
    ...  ELSE  Page should not contain element  ${NEXT}
