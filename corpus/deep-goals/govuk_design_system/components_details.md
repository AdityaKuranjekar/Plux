Source: https://design-system.service.gov.uk/components/details/

# Details

History for

Use with Nunjucks for

Make a page easier to scan by letting users reveal more detailed information only if they need it.

Open this example in a new tab: details

HTML

Nunjucks

HTML

```
<details class="govuk-details">
  <summary class="govuk-details__summary">
    <span class="govuk-details__summary-text">
      Help with nationality
    </span>
  </summary>
  <div class="govuk-details__text">
    We need to know your nationality so we can work out which elections you’re entitled to vote in.
    If you cannot provide your nationality, you’ll have to send copies of identity documents through the post.
  </div>
</details>
```

Nunjucks

See options and how to use with Nunjucks

```
{% from "govuk/components/details/macro.njk" import govukDetails %}

{% call govukDetails({
  summaryText: "Help with nationality"
}) %}
  We need to know your nationality so we can work out which elections you’re entitled to vote in.
  If you cannot provide your nationality, you’ll have to send copies of identity documents through the post.
{% endcall %}
```

## When to use this component

Use the details component to make a page easier to scan when it contains information that only some users will need.

## When not to use this component

Do not use the details component to hide information that the majority of your users will need.

## Decide between using details, accordions and tabs

The Details component, Accordion component, and Tabs component all hide sections of content which a user can choose to reveal.

Use the details component instead of tabs or an accordion if you only have 1 section of content.

The details component is less visually prominent than tabs and accordions, so tends to work better for content which is not as important to users.

## How it works

The details component is a short link that shows more detailed help text when a user clicks on it.

There are 2 ways to use the details component. You can use HTML or, if you are using Nunjucks or the GOV.UK Prototype Kit, you can use the Nunjucks macro.

Open this example in a new tab: details second

HTML

Nunjucks

HTML

```
<details class="govuk-details">
  <summary class="govuk-details__summary">
    <span class="govuk-details__summary-text">
      Help with nationality
    </span>
  </summary>
  <div class="govuk-details__text">
    We need to know your nationality so we can work out which elections you’re entitled to vote in.
    If you cannot provide your nationality, you’ll have to send copies of identity documents through the post.
  </div>
</details>
```

Nunjucks

See options and how to use with Nunjucks

```
{% from "govuk/components/details/macro.njk" import govukDetails %}

{% call govukDetails({
  summaryText: "Help with nationality"
}) %}
  We need to know your nationality so we can work out which elections you’re entitled to vote in.
  If you cannot provide your nationality, you’ll have to send copies of identity documents through the post.
{% endcall %}
```

### Write clear link text

Make the link text short and descriptive so users can quickly work out if they need to click on it.

## Research on this component

There is evidence that some users avoid clicking the link to show more details, as they think it will take them away from the page.

There are concerns that some users of voice assist software will not be able to interact with the component. Some software might require the user to specifically refer to the link to show more details as a button in order to interact with it.

## Recent changes

Date Changed Description

Oct 2024
 
 GOV.UK Frontend
 v5.7.0

Fixed incorrect bottom margin when component is collapsed.

Fixed expanded state not being announced on iOS.

Dec 2023
 
 GOV.UK Frontend
 v5.0.0

Removed JavaScript polyfill for older browsers.

Aug 2022
 
 GOV.UK Frontend
 v4.3.0

Added the ability to pass the html parameter using Nunjucks call syntax.

Removed redundant aria-hidden attribute.

Sept 2021
 
 GOV.UK Frontend
 v3.13.1

Removed unnecessary right-side padding.

Feb 2021
 Guidance

Added research section to component guidance.

View full change history

## Help improve this component

To help make sure that this page is useful, relevant and up to date, you can:

take part in the
 
 ‘Details’ discussion on GitHub
 
 and share your research

propose a change on GitHub
 – read more about
 
 how to propose changes in GitHub

## Need help?

If you’ve got a question about the GOV.UK Design System, contact the team.
