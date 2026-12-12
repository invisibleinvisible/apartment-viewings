
workspace "Apartment Viewings" "A system that allows tenants to request apartment viewings and landlords to manage viewing requests." {

    model {
        tenant = person "Tenant" "Searches for apartments and requests or cancels apartment viewings."
        landlord = person "Landlord" "Manages apartment listings and reviews viewing requests."

        apartmentViewings = softwareSystem "Apartment Viewings" "Allows tenants to request apartment viewings and landlords to manage those requests." {
            webApp = container "Web App" "The interface where tenants and landlords interact with the system." "HTML, JavaScript" "Browser"
            api = container "API" "Handles business rules, validates viewing requests, and manages their lifecycle." "Python"
            database = container "Database" "Stores tenants, landlords, apartments, viewing requests, and viewing appointments." "SQLite" "Database"
        }

        calendarService = softwareSystem "Calendar Service" "An external service used to schedule and cancel viewing appointments." "External"

        tenant -> webApp "Searches for apartments and submits viewing requests"
        landlord -> webApp "Manages listings and reviews viewing requests"
        webApp -> api "Sends requests and receives responses" "JSON/HTTP"
        api -> database "Reads and writes application data" "SQL"
        api -> calendarService "Schedules and cancels viewing appointments" "HTTPS"
    }

    views {
        systemContext apartmentViewings "context" {
            include *
            autolayout tb
        }
        container apartmentViewings "containers" {
            include *
            autolayout tb
        }
        styles {
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "External" {
                background #8a8a8a
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
            }
            element "Database" {
                shape Cylinder
            }
            element "Browser" {
                shape WebBrowser
            }
        }
    }
}
