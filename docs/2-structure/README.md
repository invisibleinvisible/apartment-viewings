# Lab 2 — Structure and data

## Class diagram (domain model)

```mermaid
classDiagram
    direction LR

    class Tenant {
        name
        email
        phone
    }

    class Landlord {
        name
        email
        phone
    }

    class Apartment {
        address
        description
        rooms
        monthlyRent
    }

    class ViewingRequest {
        preferredDateTime
        createdAt
        status : ViewingRequestStatus
        message
    }

    class ViewingAppointment {
        scheduledAt
    }

    class ViewingRequestStatus {
        <<enumeration>>
        Requested
        Confirmed
        Rejected
        Cancelled
        Completed
    }

    Landlord "1" -- "0..*" Apartment : manages
    Tenant "1" -- "0..*" ViewingRequest : submits
    Apartment "1" -- "0..*" ViewingRequest : receives
    ViewingRequest "1" -- "0..1" ViewingAppointment : results in
    ViewingRequest ..> ViewingRequestStatus
```

### How to read it

- A Landlord manages zero or more Apartments; each Apartment is managed by exactly one Landlord.
- A Tenant submits zero or more Viewing Requests; each Viewing Request is submitted by exactly one Tenant.
- An Apartment receives zero or more Viewing Requests; each Viewing Request concerns exactly one Apartment.
- A Viewing Request results in zero or one Viewing Appointment; each Viewing Appointment belongs to exactly one Viewing Request.

A rule that the diagram cannot show: A Tenant cannot have more than one active Viewing Request for the same Apartment and time slot. An active Viewing Request has the status Requested or Confirmed.

### Diagram test:

- Possible: A Tenant can submit multiple Viewing Requests for different apartments.
- Impossible: A Viewing Request cannot exist without a Tenant or an Apartment.
- Not expressible: A Tenant can have two active Viewing Requests for the same Apartment and time slot. The diagram allows this, but business rule BR-1 forbids it.

## ERD

```mermaid
erDiagram
    landlords ||--o{ apartments : manages
    tenants ||--o{ viewing_requests : submits
    apartments ||--o{ viewing_requests : receives
    viewing_requests ||--o| viewing_appointments : "results in"

    tenants {
        integer id PK
        text name
        text email UK
        text phone
    }

    landlords {
        integer id PK
        text name
        text email UK
        text phone
    }

    apartments {
        integer id PK
        integer landlord_id FK
        text address
        text description
        integer rooms
        real monthly_rent
    }

    viewing_requests {
        integer id PK
        integer tenant_id FK
        integer apartment_id FK
        timestamp preferred_date_time
        timestamp created_at
        text status
        text message
    }

    viewing_appointments {
        integer id PK
        integer viewing_request_id FK, UK
        timestamp scheduled_at
    }
```

## From the class diagram to the ERD

| In the class diagram | In the ERD | Rule used |
|---|---|---|
| Class `Tenant` | Table `tenants` | A class becomes a table; its name becomes plural and snake_case. |
| Class `Landlord` | Table `landlords` | A class becomes a table with a primary key. |
| Class `Apartment` | Table `apartments` | A class becomes a table with a primary key. |
| Class `ViewingRequest` | Table `viewing_requests` | A class becomes a table with a primary key. |
| Class `ViewingAppointment` | Table `viewing_appointments` | A class becomes a table with a primary key. |
| `Landlord "1" -- "0..*" Apartment` | `apartments.landlord_id` FK | One-to-many: the foreign key is on the "many" side. |
| `Tenant "1" -- "0..*" ViewingRequest` | `viewing_requests.tenant_id` FK | One-to-many: the foreign key is on the "many" side. |
| `Apartment "1" -- "0..*" ViewingRequest` | `viewing_requests.apartment_id` FK | One-to-many: the foreign key is on the "many" side. |
| `ViewingRequest "1" -- "0..1" ViewingAppointment` | `viewing_appointments.viewing_request_id` FK, UK | One-to-zero-or-one: a unique foreign key ensures that a request has at most one appointment. |
| `status : ViewingRequestStatus` | `viewing_requests.status` | An enumeration becomes a text column with a fixed list of allowed values. |

**A rule the ERD cannot express — and where it will be enforced:**

A Tenant cannot have more than one active Viewing Request for the same Apartment and preferred date/time. This rule will be enforced in the application code when creating a Viewing Request, by checking for an existing request with status `Requested` or `Confirmed` for the same Tenant, Apartment and time slot.
