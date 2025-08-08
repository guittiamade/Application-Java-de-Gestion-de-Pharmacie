-- phpMyAdmin SQL Dump
-- version 4.0.4
-- http://www.phpmyadmin.net
--
-- Client: localhost
-- Généré le: Ven 26 Juillet 2024 à 22:35
-- Version du serveur: 5.6.12-log
-- Version de PHP: 5.4.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de données: `pharmacie`
--
CREATE DATABASE IF NOT EXISTS `pharmacie` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `pharmacie`;

-- --------------------------------------------------------

--
-- Structure de la table `facture`
--

CREATE TABLE IF NOT EXISTS `facture` (
  `id_facture` int(11) NOT NULL AUTO_INCREMENT,
  `code_facture` varchar(200) NOT NULL,
  `date_facture` varchar(50) NOT NULL,
  `total_paye` bigint(20) NOT NULL,
  `genere_par` varchar(50) NOT NULL,
  PRIMARY KEY (`id_facture`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Structure de la table `medicament`
--

CREATE TABLE IF NOT EXISTS `medicament` (
  `id_medicament` int(11) NOT NULL AUTO_INCREMENT,
  `uniqueId` varchar(200) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `societe` varchar(200) NOT NULL,
  `quantite` bigint(20) NOT NULL,
  `prixUnit` bigint(20) NOT NULL,
  PRIMARY KEY (`id_medicament`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Contenu de la table `medicament`
--

INSERT INTO `medicament` (`id_medicament`, `uniqueId`, `nom`, `societe`, `quantite`, `prixUnit`) VALUES
(3, '1001', 'paracetamole', 'CAMEG', 201, 100),
(4, '2001', 'Efferalgant', 'CAMEG', 150, 800);

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

CREATE TABLE IF NOT EXISTS `utilisateur` (
  `id_utilisateur` int(11) NOT NULL AUTO_INCREMENT,
  `userRole` varchar(200) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `dateNais` varchar(50) NOT NULL,
  `telephone` varchar(50) NOT NULL,
  `email` varchar(200) NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` varchar(50) NOT NULL,
  `addresse` varchar(200) NOT NULL,
  PRIMARY KEY (`id_utilisateur`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Contenu de la table `utilisateur`
--

INSERT INTO `utilisateur` (`id_utilisateur`, `userRole`, `nom`, `dateNais`, `telephone`, `email`, `username`, `password`, `addresse`) VALUES
(1, 'Admin', 'Admin', '08-12-2004', '+22656192353', 'guittiamade04@gmail.com', 'admin', '4002', 'Ouagadougou'),
(3, 'Pharmaciste', 'test1', '06-07-2024', '+22689562321', 'test1@gmail.com', 'test1', '1234', 'testtestout');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
