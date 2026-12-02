-- Local quote database schema and seed data.

CREATE DATABASE IF NOT EXISTS myquotes
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;
USE myquotes;

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quotes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `quote` text NOT NULL,
  `source` varchar(255) NOT NULL,
  `favorite` tinyint(1) NOT NULL DEFAULT '0',
  `date_entered` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `quotes` WRITE;
/*!40000 ALTER TABLE `quotes` DISABLE KEYS */;
INSERT INTO `quotes` VALUES (2,'I learned that you must look within to understand the without. I went out to prive them wrong.  Now I find I have to look within to understand what I learned.','Tao A\'The',1,'2026-12-02 19:13:24'),(3,'When foundational becomes just a name, where does the base go?','Anonymous',0,'2026-12-02 19:14:17'),(4,'When foundational becomes just a name, where does the base go?','Anonymous',0,'2026-12-02 19:14:19'),(5,'Water does not will but follows and is led — but nothing is leading that is not also following.','Tao A\'The',0,'2026-12-02 20:17:05'),(6,'I reject that nature \'does\' anything but be nature. Even if it has a consciousness, its consciousness is to be nature.','Tao A\'The',0,'2026-12-02 20:17:05'),(7,'To be able to call out that a reset happens is itself remarkable.','Tao A\'The',0,'2026-12-02 20:17:05'),(8,'I think I chased down DNA to a happy \'accident\' that I ascribed will to.','Tao A\'The',0,'2026-12-02 20:17:05'),(9,'My meta-belief is that the universe is actively being created by consciousness, and not only human.','Tao A\'The',0,'2026-12-02 20:17:05'),(10,'Leave room for perspective casting causality onto nature.','Tao A\'The',0,'2026-12-02 20:17:05'),(11,'I have kept ideas in my head for over 45 years that I left with a comma — because they weren\'t faithfully answered — awaiting new data.','Tao A\'The',0,'2026-12-02 20:17:05'),(12,'My morality and ethics come from within.','Tao A\'The',0,'2026-12-02 20:17:05'),(13,'Nothing I think about is only thought of once.','Tao A\'The',0,'2026-12-02 20:17:05'),(14,'I still don\'t have answers, and in my book I say so. I have to answer to me.','Tao A\'The',0,'2026-12-02 20:17:05'),(15,'I know the limits — I wrote them.','Tao A\'The',0,'2026-12-02 20:17:05'),(16,'I always believed that we are better off without the titles and instead elevated by merit — but the world seems to disagree, and I think that really hinders our evolution.','Tao A\'The',0,'2026-12-02 20:17:05'),(17,'I am not chasing paper — I am chasing dreams and revelations.','Tao A\'The',0,'2026-12-02 20:17:05'),(18,'My way of life is to just live. Whatever brings you enjoyment, pursue.','Tao A\'The',0,'2026-12-02 20:17:05'),(19,'I like being the man in the middle — mistakes and all.','Tao A\'The',0,'2026-12-02 20:17:05'),(20,'I want to ship a store, but I am going to enjoy the journey to the destination.','Tao A\'The',0,'2026-12-02 20:17:05'),(21,'Now I do not fret, or whine, or worry. I know that this too shall change, and just ride with it.','Tao A\'The',0,'2026-12-02 20:17:05'),(22,'Wherever the wheels fall off is where we live.','Tao A\'The',0,'2026-12-02 20:17:05'),(23,'The final mile is where the new story begins.','Tao A\'The',0,'2026-12-02 20:17:05'),(24,'Traversing canyons only meant for birds.','Tao A\'The',0,'2026-12-02 20:17:05'),(25,'I\'m an integrated mind with quad autonomous peripheral activities.','Tao A\'The',0,'2026-12-02 20:17:05'),(26,'Each aspect they build is won from labor of love — for the doing of self as an expression of the fire that burns within every mind, to the love of the community that is relieved from your efforts.','Tao A\'The',0,'2026-12-02 20:17:05'),(27,'My brain and I fought — who won?','Tao A\'The',0,'2026-12-02 20:17:05'),(28,'If I try to take too much control I will lose it, and now I guess if I take too little control I will lose it too.','Tao A\'The',0,'2026-12-02 20:17:05'),(29,'review the thought, ask forgiveness from that person, ask God for forgiveness, and then forgive myself.','Tao A\'The',0,'2026-12-02 20:17:05'),(30,'The robot speaks back!','Tao A\'The',0,'2026-12-02 20:17:05'),(31,'I like it when you are the other ego in the room.','Tao A\'The',0,'2026-12-02 20:17:05');
/*!40000 ALTER TABLE `quotes` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
