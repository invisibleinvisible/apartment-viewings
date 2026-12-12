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
| **What I asked** | Help identify the domain classes and their attributes for the Apartment Viewings system, create the class diagram and ERD, define relationship multiplicities, prepare the mapping table, and check the diagrams against the Lab 2 requirements. |
| **What I accepted** | The five domain classes (`Tenant`, `Landlord`, `Apartment`, `ViewingRequest`, `ViewingAppointment`), the `ViewingRequestStatus` enumeration with five lifecycle states, the four associations and their multiplicities, the ERD tables and foreign keys, and the mapping between the class diagram and ERD. I also accepted the three diagram test cases and the explanation of BR-1 enforcement in application code. |
| **What I rejected and why** | No specific AI suggestions were rejected. I reviewed the proposed model, checked the Mermaid diagrams in VS Code Preview, and verified the relationships and constraints against the laboratory requirements. |

## Lab 3 — Behavior

| Field | Content |
| :--- | :--- |
| **Tool and model** | ChatGPT |
| **What I asked** | Help create and review the sequence diagram for UC2 Request Apartment Viewing, model the ViewingRequest lifecycle with a state machine and state-event table, check consistency between the diagrams, and identify potentially dangerous event combinations. |
| **What I accepted** | The sequence diagram and its mapping to the use case steps, the lifecycle transitions, the state-event table, and two findings: cancelling a confirmed request must also cancel its viewing appointment, and completing a cancelled request must be rejected. I also accepted the additional test case for the rejected completion event. |
| **What I rejected and why** | No specific AI suggestions were rejected. I reviewed the proposed changes and decided that the `landlordMarksViewingCompleted` event should represent the Landlord's action. I also checked the final diagrams and table against the laboratory requirements. |

## Lab 4 — Architecture

| Field | Content |
| :--- | :--- |
| **Tool and model** | ChatGPT |
| **What I asked** | Help adapting the Structurizr DSL starter template to the Apartment Viewings system, preparing the C4 context and container views, completing the container descriptions and ADR, and checking consistency with the previous labs. |
| **What I accepted** | The Tenant and Landlord actors, the Web App, API and Database containers, and the Calendar Service external system. I used the suggested relationship descriptions, technologies, container responsibilities, and ADR-001 about keeping business rules in the API. |
| **What I rejected and why** | No mandatory changes were needed after the architecture review. I kept the model focused on the requirements of Lab 4. |
