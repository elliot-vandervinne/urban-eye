
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `captures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `captures` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titre` varchar(200) NOT NULL,
  `lieu` varchar(200) NOT NULL,
  `prise_le` date NOT NULL,
  `categorie` varchar(20) NOT NULL,
  `image` varchar(200) NOT NULL,
  `lat` decimal(9,6) DEFAULT NULL,
  `lng` decimal(9,6) DEFAULT NULL,
  `auteur` varchar(50) NOT NULL DEFAULT 'demo',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40000 ALTER TABLE `captures` DISABLE KEYS */;
INSERT INTO `captures` VALUES (1,'Chat masqué','Rue Haute','2026-11-04','stickers','capture-sticker.png',50.836700,4.347900,'demo'),(2,'Friterie, lettres peintes','Place Jourdan','2026-11-05','enseignes','capture-enseigne.png',50.834100,4.381200,'demo'),(3,'Baleine sur un pignon','Quai des Charbonnages','2026-11-05','graff','capture-graff.png',50.856700,4.340300,'demo'),(4,'Un fauteuil sur un abribus','Avenue Louise','2026-11-06','wtf','capture-wtf.png',50.827900,4.368200,'demo'),(5,'Oeil fluo sur un poteau','Gare du Midi','2026-11-07','stickers','capture-sticker.png',50.835700,4.336100,'demo'),(6,'Néon d\'une ancienne pharmacie','Chaussée d\'Ixelles','2026-11-08','enseignes','capture-enseigne.png',50.833500,4.366100,'demo'),(7,'Renard sous le pont','Rue Gray','2026-11-09','graff','capture-graff.png',50.832600,4.380700,'demo'),(8,'Une baignoire sur un balcon','Parvis de Saint-Gilles','2026-11-10','wtf','capture-wtf.png',50.828600,4.345300,'demo'),(9,'Schéma MEMEX au bic','Laeken','2026-06-16','wtf','elliot-1.jpg',NULL,NULL,'Elliot'),(10,'Un dégradé vert','Laeken','2026-11-30','wtf','elliot-2.jpg',NULL,NULL,'Elliot');
/*!40000 ALTER TABLE `captures` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

