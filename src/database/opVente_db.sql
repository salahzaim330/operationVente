-- TABLE CATEGORIE
CREATE TABLE Categorie (
    idCat NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nomCat VARCHAR2(50) NOT NULL
);

-- TABLE ARTICLE
CREATE TABLE Article (
    idArt NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nomArt VARCHAR2(100) NOT NULL,
    idCat NUMBER NOT NULL,
    CONSTRAINT fk_article_categorie FOREIGN KEY (idCat)
        REFERENCES Categorie(idCat)
);

-- TABLE CLIENT
CREATE TABLE Client (
    idClt NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nomClt VARCHAR2(50) NOT NULL,
    prenomClt VARCHAR2(50),
    telClt VARCHAR2(20)
);

-- TABLE COMMANDE
CREATE TABLE Commande (
    idCmd NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dateCmd DATE DEFAULT SYSDATE,
    idClt NUMBER NOT NULL,
    CONSTRAINT fk_commande_client FOREIGN KEY (idClt)
        REFERENCES Client(idClt)
);

-- TABLE FORMER (Détail de la commande : quels articles sont commandés)
CREATE TABLE Former (
    idCmd NUMBER NOT NULL,
    idArt NUMBER NOT NULL,
    quantite NUMBER DEFAULT 1,
    prixUnit NUMBER,
    CONSTRAINT pk_former PRIMARY KEY (idCmd, idArt),
    CONSTRAINT fk_former_commande FOREIGN KEY (idCmd)
        REFERENCES Commande(idCmd),
    CONSTRAINT fk_former_article FOREIGN KEY (idArt)
        REFERENCES Article(idArt)
);

-- TABLE UNITE_REGLEMENT (paiements de commandes)
CREATE TABLE UniteReglement (
    idReglement NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    typeReglement VARCHAR2(30),
    montant NUMBER,
    idCmd NUMBER,
    CONSTRAINT fk_reglement_commande FOREIGN KEY (idCmd)
        REFERENCES Commande(idCmd)
);