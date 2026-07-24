using {demo as demoval} from '../db/schemacusthand';

service CatalogService @(path: '/browse') {
    entity Books as
        select from demoval.Books {
            *
        }
}
