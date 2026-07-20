using {demo as my} from '../db/schema';

service MyCatalogService {
    entity Books as
        select from my.Books {
            *
        }
}
