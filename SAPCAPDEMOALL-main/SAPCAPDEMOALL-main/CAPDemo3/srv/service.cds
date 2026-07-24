using {sap.localhost.newsintranet as news} from '../db/schema';

service NewsService {
    entity News as projection on news.News;
}
