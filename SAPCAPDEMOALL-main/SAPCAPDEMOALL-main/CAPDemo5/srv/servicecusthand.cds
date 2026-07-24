using {demo as demoval} from '../db/schemacusthand';

service MyCatalogService  {
    entity Books as
        select from demoval.Books {
            *
        }
}
