using{com.acc.etagproj as my} from '../db/schemaetag2';

service BusinessPartnerService @(path:'/businesspartnerspath') {
    entity Supplier as projection on my.BusinessPartner;
}