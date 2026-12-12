# AI log

One short entry per lab — a few honest lines are enough.  
If you did not use AI in a lab, write one line instead: "Lab 2 — AI not used."  
Never give an AI tool passwords, keys or other people's personal data.

## Lab 1 — Requirements

| Field | Content |
| :--- | :--- |
| **Tool and model** | ChatGPT |
| **What I asked** | Help define the domain "Apartment Viewings", structure the use case diagram in PlantUML, prepare the specification for UC2 Request Apartment Viewing, and check the requirements for consistency with the lab instructions. |
| **What I accepted** | The two human actors (`Tenant`, `Landlord`), the external system (`Calendar Service`), the main use case (`Request Apartment Viewing`), the use case diagram structure, the five-step main success scenario, two extensions, and the two business rules for duplicate viewing requests and landlord confirmation. |
| **What I rejected and why** | Rejected numbering the duplicate-request extension as 4a. The duplicate check is performed at step 3 of the main scenario, so the extension must be numbered 3a to match the step where the condition occurs. |

## Lab 2 — Structure and data

| Field | Content |
| :--- | :--- |
| **Tool and model** | ChatGPT |
| **What I used AI for** | I used AI to help identify domain classes, define their attributes and relationships, create the class diagram and derive the ERD for the Apartment Viewings system. |
| **What I accepted** | I used the proposed domain classes: Tenant, Landlord, Apartment, ViewingRequest, and ViewingAppointment. I also used the ViewingRequestStatus enumeration, relationship multiplicities, foreign key mapping, and the mapping table between the class diagram and ERD. |
| **What I checked** | I checked the Mermaid diagrams in VS Code Preview and reviewed the relationships, primary keys, foreign keys, and unique constraint. I also added tests for possible, impossible, and not-expressible situations in the class diagram. |
| **Business rule** | AI helped describe BR-1: a Tenant cannot have more than one active Viewing Request for the same Apartment and time slot. I specified that this rule would be enforced in application code. |
