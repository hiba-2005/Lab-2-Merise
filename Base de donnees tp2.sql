/*==============================================================*/
/* Nom de SGBD :  MySQL 4.0                                     */
/* Date de création :  11/12/2025 16:58:38                      */
/*==============================================================*/


drop index PASSER_FK on COMMANDE;

drop index CONTENIR2_FK on CONTENIR;

drop index CONTENIR_FK on CONTENIR;

drop table if exists CLIENT;

drop table if exists COMMANDE;

drop table if exists CONTENIR;

drop table if exists PRODUIT;

/*==============================================================*/
/* Table : CLIENT                                               */
/*==============================================================*/
create table CLIENT
(
   IDCLIENT                       int                            not null,
   NOMCLIENT                      text                           not null,
   PRENOMCLIENT                   text                           not null,
   ADRESSECLIENT                  text                           not null,
   primary key (IDCLIENT)
)
type = InnoDB;

/*==============================================================*/
/* Table : COMMANDE                                             */
/*==============================================================*/
create table COMMANDE
(
   NUMCMD                         int                            not null,
   IDCLIENT                       int                            not null,
   DATECMD                        date                           not null,
   QTECMD                         int                            not null,
   primary key (NUMCMD)
)
type = InnoDB;

/*==============================================================*/
/* Index : PASSER_FK                                            */
/*==============================================================*/
create index PASSER_FK on COMMANDE
(
   IDCLIENT
);

/*==============================================================*/
/* Table : CONTENIR                                             */
/*==============================================================*/
create table CONTENIR
(
   NUMCMD                         int                            not null,
   CODEPROD                       text                           not null,
   QTECMD                         int                            not null,
   primary key (NUMCMD, CODEPROD)
)
type = InnoDB;

/*==============================================================*/
/* Index : CONTENIR_FK                                          */
/*==============================================================*/
create index CONTENIR_FK on CONTENIR
(
   NUMCMD
);

/*==============================================================*/
/* Index : CONTENIR2_FK                                         */
/*==============================================================*/
create index CONTENIR2_FK on CONTENIR
(
   CODEPROD
);

/*==============================================================*/
/* Table : PRODUIT                                              */
/*==============================================================*/
create table PRODUIT
(
   CODEPROD                       text                           not null,
   LIBPROD                        text                           not null,
   PRIXUNIT                       decimal                        not null,
   primary key (CODEPROD)
)
type = InnoDB;

alter table COMMANDE add constraint FK_PASSER foreign key (IDCLIENT)
      references CLIENT (IDCLIENT) on delete restrict on update restrict;

alter table CONTENIR add constraint FK_CONTENIR foreign key (NUMCMD)
      references COMMANDE (NUMCMD) on delete restrict on update restrict;

alter table CONTENIR add constraint FK_CONTENIR2 foreign key (CODEPROD)
      references PRODUIT (CODEPROD) on delete restrict on update restrict;

