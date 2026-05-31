using {sap.capire.incidents as my} from '../db/Schema';

service ProcessService {
    entity Incidents as projection on my.Incidents;

    @readonly
    entity Customers as projection on my.Customers;

}

service AdminService {
    entity Customers as projection on my.Customers;
    entity Incidents as projection on my.Incidents;
}

annotate ProcessService.Incidents with @odata.draft.enabled;