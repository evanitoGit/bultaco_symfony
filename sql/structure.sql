/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.0.2-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: dockerDB
-- ------------------------------------------------------
-- Server version	13.0.2-MariaDB-ubu2604

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `alertes_stock`
--

DROP TABLE IF EXISTS `alertes_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `alertes_stock` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `piece_id` int(11) NOT NULL,
  `email` varchar(180) NOT NULL,
  `langue` char(2) NOT NULL DEFAULT 'fr' COMMENT 'langue de l''e-mail envoyé',
  `jeton` char(32) NOT NULL COMMENT 'lien « Ne plus être prévenu »',
  `date_demande` datetime NOT NULL DEFAULT current_timestamp(),
  `date_envoi` datetime DEFAULT NULL COMMENT 'NULL = en attente',
  PRIMARY KEY (`id`),
  UNIQUE KEY `piece_email` (`piece_id`,`email`),
  UNIQUE KEY `jeton` (`jeton`),
  KEY `email` (`email`),
  CONSTRAINT `alertes_stock_ibfk_1` FOREIGN KEY (`piece_id`) REFERENCES `pieces_detachees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `nom_en` varchar(100) DEFAULT NULL,
  `nom_es` varchar(100) DEFAULT NULL,
  `ordre` int(11) DEFAULT 0,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `client_motos`
--

DROP TABLE IF EXISTS `client_motos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `client_motos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `modele_id` int(11) NOT NULL COMMENT 'modèle du menu « Ma moto » (modeles_moto)',
  `annee` smallint(5) unsigned DEFAULT NULL,
  `surnom` varchar(60) DEFAULT NULL COMMENT 'ex. « la rouge », « celle de papa »',
  `alertes` tinyint(1) NOT NULL DEFAULT 1 COMMENT 'e-mail quand une pièce compatible est ajoutée',
  `date_ajout` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  KEY `modele_id` (`modele_id`),
  CONSTRAINT `client_motos_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `client_motos_ibfk_2` FOREIGN KEY (`modele_id`) REFERENCES `modeles_moto` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `client_panier`
--

DROP TABLE IF EXISTS `client_panier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `client_panier` (
  `client_id` int(11) NOT NULL,
  `piece_id` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `date_ajout` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`client_id`,`piece_id`),
  KEY `piece_id` (`piece_id`),
  CONSTRAINT `client_panier_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `client_panier_ibfk_2` FOREIGN KEY (`piece_id`) REFERENCES `pieces_detachees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `client_reinitialisations`
--

DROP TABLE IF EXISTS `client_reinitialisations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `client_reinitialisations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `selecteur` varchar(32) NOT NULL,
  `verificateur_hash` varchar(128) NOT NULL,
  `date_demande` datetime NOT NULL,
  `date_expiration` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `selecteur` (`selecteur`),
  KEY `client_id` (`client_id`),
  CONSTRAINT `client_reinitialisations_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(180) NOT NULL,
  `password` varchar(255) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `telephone` varchar(30) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `code_postal` varchar(10) DEFAULT NULL,
  `ville` varchar(100) DEFAULT NULL,
  `pays` varchar(100) DEFAULT 'France',
  `langue` char(2) NOT NULL DEFAULT 'fr',
  `email_verifie` tinyint(1) NOT NULL DEFAULT 0,
  `date_creation` datetime NOT NULL DEFAULT current_timestamp(),
  `derniere_connexion` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commande_lignes`
--

DROP TABLE IF EXISTS `commande_lignes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commande_lignes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `commande_id` int(11) NOT NULL,
  `piece_id` int(11) DEFAULT NULL,
  `nom_piece` varchar(150) NOT NULL,
  `prix_unitaire` decimal(10,2) NOT NULL,
  `quantite` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `commande_id` (`commande_id`),
  KEY `piece_id` (`piece_id`),
  CONSTRAINT `commande_lignes_ibfk_1` FOREIGN KEY (`commande_id`) REFERENCES `commandes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `commande_lignes_ibfk_2` FOREIGN KEY (`piece_id`) REFERENCES `pieces_detachees` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commandes`
--

DROP TABLE IF EXISTS `commandes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commandes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) DEFAULT NULL,
  `reference` varchar(20) NOT NULL,
  `statut` enum('en_attente','payee','expediee','annulee') NOT NULL DEFAULT 'en_attente',
  `stock_restitue` tinyint(1) NOT NULL DEFAULT 0,
  `prenom` varchar(100) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(180) NOT NULL,
  `telephone` varchar(30) DEFAULT NULL,
  `adresse` varchar(255) NOT NULL,
  `code_postal` varchar(10) NOT NULL,
  `ville` varchar(100) NOT NULL,
  `pays` varchar(100) NOT NULL DEFAULT 'France',
  `mode_paiement` enum('virement','cheque','carte') NOT NULL,
  `commentaire` text DEFAULT NULL,
  `langue` char(2) NOT NULL DEFAULT 'fr',
  `total` decimal(10,2) NOT NULL,
  `date_commande` timestamp NOT NULL DEFAULT current_timestamp(),
  `stripe_session_id` varchar(255) DEFAULT NULL COMMENT 'session de paiement Stripe en cours',
  `stripe_paiement_id` varchar(255) DEFAULT NULL COMMENT 'paiement Stripe (pi_…), pour retrouver ou rembourser',
  `date_paiement` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reference` (`reference`),
  KEY `client_id` (`client_id`),
  KEY `stripe_session_id` (`stripe_session_id`),
  CONSTRAINT `commandes_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `demandes_pieces`
--

DROP TABLE IF EXISTS `demandes_pieces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `demandes_pieces` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) DEFAULT NULL COMMENT 'compte client, si la personne était connectée',
  `nom` varchar(150) NOT NULL,
  `email` varchar(180) NOT NULL,
  `telephone` varchar(30) DEFAULT NULL,
  `modele_id` int(11) DEFAULT NULL COMMENT 'modèle de moto choisi dans la liste',
  `modele_autre` varchar(100) DEFAULT NULL COMMENT 'modèle saisi à la main (« Autre »)',
  `annee` varchar(20) DEFAULT NULL,
  `description` text NOT NULL,
  `photos` text DEFAULT NULL COMMENT 'liste JSON des photos (dossier var/demandes/, non public)',
  `langue` char(2) NOT NULL DEFAULT 'fr',
  `statut` enum('nouvelle','en_cours','trouvee','introuvable') NOT NULL DEFAULT 'nouvelle',
  `reponse` text DEFAULT NULL COMMENT 'dernière réponse envoyée au client',
  `date_reponse` datetime DEFAULT NULL,
  `date_demande` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  KEY `email` (`email`),
  KEY `statut` (`statut`),
  KEY `demandes_pieces_ibfk_2` (`modele_id`),
  CONSTRAINT `demandes_pieces_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL,
  CONSTRAINT `demandes_pieces_ibfk_2` FOREIGN KEY (`modele_id`) REFERENCES `modeles_moto` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `garage_notifications`
--

DROP TABLE IF EXISTS `garage_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `garage_notifications` (
  `client_id` int(11) NOT NULL,
  `piece_id` int(11) NOT NULL,
  `date_envoi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`client_id`,`piece_id`),
  KEY `piece_id` (`piece_id`),
  CONSTRAINT `garage_notifications_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `garage_notifications_ibfk_2` FOREIGN KEY (`piece_id`) REFERENCES `pieces_detachees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `messenger_messages`
--

DROP TABLE IF EXISTS `messenger_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `messenger_messages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `body` longtext NOT NULL,
  `headers` longtext NOT NULL,
  `queue_name` varchar(190) NOT NULL,
  `created_at` datetime NOT NULL,
  `available_at` datetime NOT NULL,
  `delivered_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_75EA56E0FB7336F0E3BD61CE16BA31DBBF396750` (`queue_name`,`available_at`,`delivered_at`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `modeles_emblematiques`
--

DROP TABLE IF EXISTS `modeles_emblematiques`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `modeles_emblematiques` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `annee_debut` varchar(20) DEFAULT NULL,
  `annee_fin` varchar(20) DEFAULT NULL,
  `cylindree` varchar(50) DEFAULT NULL,
  `type_moto` varchar(100) DEFAULT NULL,
  `type_moto_en` varchar(100) DEFAULT NULL,
  `type_moto_es` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `description_es` text DEFAULT NULL,
  `caracteristiques` text DEFAULT NULL,
  `caracteristiques_en` text DEFAULT NULL,
  `caracteristiques_es` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `ordre` int(11) DEFAULT 0,
  `date_ajout` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `modeles_moto`
--

DROP TABLE IF EXISTS `modeles_moto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `modeles_moto` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `cylindree` varchar(50) DEFAULT NULL,
  `annees` varchar(50) DEFAULT NULL,
  `modele_album_id` int(11) DEFAULT NULL COMMENT 'fiche du même modèle dans l''album (facultatif)',
  `ordre` int(11) NOT NULL DEFAULT 0,
  `date_ajout` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nom` (`nom`),
  KEY `modele_album_id` (`modele_album_id`),
  CONSTRAINT `modeles_moto_ibfk_1` FOREIGN KEY (`modele_album_id`) REFERENCES `modeles_emblematiques` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `piece_modeles`
--

DROP TABLE IF EXISTS `piece_modeles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `piece_modeles` (
  `piece_id` int(11) NOT NULL,
  `modele_id` int(11) NOT NULL,
  PRIMARY KEY (`piece_id`,`modele_id`),
  KEY `modele_id` (`modele_id`),
  CONSTRAINT `piece_modeles_ibfk_1` FOREIGN KEY (`piece_id`) REFERENCES `pieces_detachees` (`id`) ON DELETE CASCADE,
  CONSTRAINT `piece_modeles_ibfk_2` FOREIGN KEY (`modele_id`) REFERENCES `modeles_moto` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `piece_photos`
--

DROP TABLE IF EXISTS `piece_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `piece_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `piece_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `ordre` int(11) NOT NULL DEFAULT 0,
  `date_ajout` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `piece_id` (`piece_id`),
  CONSTRAINT `piece_photos_ibfk_1` FOREIGN KEY (`piece_id`) REFERENCES `pieces_detachees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pieces_detachees`
--

DROP TABLE IF EXISTS `pieces_detachees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pieces_detachees` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(150) NOT NULL,
  `nom_en` varchar(150) DEFAULT NULL,
  `nom_es` varchar(150) DEFAULT NULL,
  `reference_origine` varchar(50) DEFAULT NULL COMMENT 'numéro de pièce Bultaco',
  `description` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `description_es` text DEFAULT NULL,
  `description_longue` text DEFAULT NULL,
  `description_longue_en` text DEFAULT NULL,
  `description_longue_es` text DEFAULT NULL,
  `prix` decimal(10,2) NOT NULL,
  `stock` int(10) unsigned DEFAULT NULL,
  `universelle` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 = compatible avec toutes les motos',
  `image_path` varchar(255) DEFAULT NULL,
  `sous_categorie_id` int(11) NOT NULL,
  `date_ajout` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `sous_categorie_id` (`sous_categorie_id`),
  CONSTRAINT `pieces_detachees_ibfk_1` FOREIGN KEY (`sous_categorie_id`) REFERENCES `sous_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pilotes_emblematiques`
--

DROP TABLE IF EXISTS `pilotes_emblematiques`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pilotes_emblematiques` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `date_naissance` varchar(50) DEFAULT NULL,
  `date_naissance_en` varchar(50) DEFAULT NULL,
  `date_naissance_es` varchar(50) DEFAULT NULL,
  `date_deces` varchar(50) DEFAULT NULL,
  `date_deces_en` varchar(50) DEFAULT NULL,
  `date_deces_es` varchar(50) DEFAULT NULL,
  `nationalite` varchar(50) DEFAULT NULL,
  `nationalite_en` varchar(50) DEFAULT NULL,
  `nationalite_es` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `description_es` text DEFAULT NULL,
  `palmares` text DEFAULT NULL,
  `palmares_en` text DEFAULT NULL,
  `palmares_es` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `ordre` int(11) DEFAULT 0,
  `date_ajout` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pressbook`
--

DROP TABLE IF EXISTS `pressbook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pressbook` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titre` varchar(200) NOT NULL,
  `titre_en` varchar(200) DEFAULT NULL,
  `titre_es` varchar(200) DEFAULT NULL,
  `type_contenu` enum('article','magazine','photo','logo','illustration') NOT NULL,
  `date_publication` varchar(50) DEFAULT NULL,
  `date_publication_en` varchar(50) DEFAULT NULL,
  `date_publication_es` varchar(50) DEFAULT NULL,
  `source` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `description_es` text DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `lien_externe` varchar(255) DEFAULT NULL,
  `date_ajout` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `reglages`
--

DROP TABLE IF EXISTS `reglages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reglages` (
  `cle` varchar(50) NOT NULL,
  `valeur` text DEFAULT NULL,
  `date_modification` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`cle`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `restauration_photos`
--

DROP TABLE IF EXISTS `restauration_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `restauration_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom_modele` varchar(100) NOT NULL,
  `nom_modele_en` varchar(100) DEFAULT NULL,
  `nom_modele_es` varchar(100) DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `colonne` enum('gauche','droite') NOT NULL,
  `ordre` int(11) DEFAULT 0,
  `date_ajout` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `restaurations`
--

DROP TABLE IF EXISTS `restaurations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titre` varchar(150) NOT NULL,
  `titre_en` varchar(150) DEFAULT NULL,
  `titre_es` varchar(150) DEFAULT NULL,
  `photo_avant` varchar(255) DEFAULT NULL,
  `photo_apres` varchar(255) DEFAULT NULL,
  `ordre` int(11) NOT NULL DEFAULT 0,
  `date_ajout` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sous_categories`
--

DROP TABLE IF EXISTS `sous_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sous_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `nom_en` varchar(100) DEFAULT NULL,
  `nom_es` varchar(100) DEFAULT NULL,
  `categorie_id` int(11) NOT NULL,
  `ordre` int(11) DEFAULT 0,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `categorie_id` (`categorie_id`),
  CONSTRAINT `sous_categories_ibfk_1` FOREIGN KEY (`categorie_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `textes`
--

DROP TABLE IF EXISTS `textes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `textes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `section` varchar(50) NOT NULL,
  `contenu` text NOT NULL,
  `contenu_en` text DEFAULT NULL,
  `contenu_es` text DEFAULT NULL,
  `date_modification` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed
