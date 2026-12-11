# Lab 1 — Requirements

## Use case diagram

![Use case diagram](use-case-diagram.svg)

Source: [use-case-diagram.puml](use-case-diagram.puml)

| Actor | Kind | What they want from the system |
|---|---|---|
| **Tenant** | primary, a person | Search for available apartments and request a viewing. |
| **Landlord** | primary, a person | Manage apartment listings and review viewing requests. |
| **Calendar Service** | supporting, an external system | Check availability and create calendar events for confirmed viewings. |

## Use case specification: UC2 Request Apartment Viewing

<!-- Replace the title with the number and the name of YOUR main use case — the same name as in the diagram. -->

| Field | Content |
|---|---|
| **Primary actor** | Tenant |
| **Level** | user goal |
| **Precondition** | The tenant is signed in and the apartment listing exists and is visible in the system. |
| **Success guarantee** | A new Viewing Request is stored with the status Requested and is associated with the Tenant and Apartment. |

**Main success scenario**

1. Tenant selects an apartment and chooses a preferred viewing date and time.
2. System checks whether the apartment is available for viewing.
3. System checks whether the Tenant already has an active Viewing Request for the same apartment and time slot.
4. System creates a new Viewing Request with the status Requested.
5. System displays the confirmation that the request has been submitted.

**Extensions**

- **2a.** The apartment is not available for viewing:
  The system informs the Tenant that the selected apartment is unavailable. The use case ends.
- **3a.**The Tenant already has an active Viewing Request for the same apartment and time slot:
  The system informs the Tenant that a duplicate request cannot be created. The use case ends.

**Words used above.**
- Viewing Request — a request submitted by a Tenant to arrange an apartment viewing.
- Active Viewing Request — a Viewing Request with the status Requested or Confirmed.
- Apartment availability — whether the apartment can be viewed at the selected date and time.
