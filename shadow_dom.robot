* Settings *
Library    SeleniumLibrary

* Variables *
${URL}  https://testautomationpractice.blogspot.com/

* Test Cases *
Test Shadow DOM
    Open Browser    ${URL}  chrome
    Maximize Browser Window
    ${shadow_text_element}=  Get Shadow DOM    div[id="shadow_host"]  input[type="text"]
    Input Text    ${shadow_text_element}  Mani
    ${shadow_button_element}=  Get Shadow DOM    div[id="shadow_host"]  input[type="checkbox"]
    Click Element    ${shadow_button_element}

    Sleep    5s
    Close All Browsers

* Keywords *
Get Shadow DOM
    [Arguments]    ${parent_locator}  ${child_locator}
    ${element}=  Execute Javascript
    ...  return document.querySelector('${parent_locator}')
    ...  .shadowRoot.querySelector('${child_locator}')
    # it will go to the parent selector then goes inside shadowRoot and finds the child locator given
    RETURN    ${element}