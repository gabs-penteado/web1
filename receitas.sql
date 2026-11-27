-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema receitas
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema receitas
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `receitas` DEFAULT CHARACTER SET utf8mb3 ;
USE `receitas` ;

-- -----------------------------------------------------
-- Table `receitas`.`ingredientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `receitas`.`ingredientes` (
  `id_ingredientes` INT NOT NULL,
  `nome` VARCHAR(70) NOT NULL,
  `unidade_med` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_ingredientes`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `receitas`.`receita`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `receitas`.`receita` (
  `id_receita` INT NOT NULL,
  `nome` VARCHAR(45) NOT NULL,
  `descricao` VARCHAR(80) NOT NULL,
  `url_imagem` VARCHAR(100) NOT NULL,
  `tempo_preparo` TIME NOT NULL,
  `modo_preparo` TIME NOT NULL,
  PRIMARY KEY (`id_receita`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `receitas`.`receita_ingrediente`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `receitas`.`receita_ingrediente` (
  `RECEITA_id_receita` INT NOT NULL,
  `INGREDIENTES_id_ingredientes` INT NOT NULL,
  `quantidade` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`RECEITA_id_receita`, `INGREDIENTES_id_ingredientes`),
  INDEX `fk_RECEITA_has_INGREDIENTES_INGREDIENTES1_idx` (`INGREDIENTES_id_ingredientes` ASC) VISIBLE,
  INDEX `fk_RECEITA_has_INGREDIENTES_RECEITA1_idx` (`RECEITA_id_receita` ASC) VISIBLE,
  CONSTRAINT `fk_RECEITA_has_INGREDIENTES_INGREDIENTES1`
    FOREIGN KEY (`INGREDIENTES_id_ingredientes`)
    REFERENCES `receitas`.`ingredientes` (`id_ingredientes`),
  CONSTRAINT `fk_RECEITA_has_INGREDIENTES_RECEITA1`
    FOREIGN KEY (`RECEITA_id_receita`)
    REFERENCES `receitas`.`receita` (`id_receita`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `receitas`.`usuario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `receitas`.`usuario` (
  `id_usuario` INT NOT NULL,
  `nome` VARCHAR(30) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `senha` VARCHAR(15) NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) VISIBLE,
  UNIQUE INDEX `nome_UNIQUE` (`nome` ASC) VISIBLE,
  UNIQUE INDEX `senha_UNIQUE` (`senha` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `receitas`.`usuario_avalia`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `receitas`.`usuario_avalia` (
  `id_avaliacao` INT NOT NULL,
  `USUARIO_id_usuario` INT NOT NULL,
  `RECEITA_id_receita` INT NOT NULL,
  `nota` INT NOT NULL,
  `comentario` VARCHAR(200) NOT NULL,
  `data_avaliacao` DATE NOT NULL,
  PRIMARY KEY (`id_avaliacao`),
  INDEX `fk_AVALIAÇÂO_RECEITA1_idx` (`RECEITA_id_receita` ASC) VISIBLE,
  INDEX `fk_AVALIAÇÂO_USUARIO1_idx` (`USUARIO_id_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_AVALIAÇÂO_RECEITA1`
    FOREIGN KEY (`RECEITA_id_receita`)
    REFERENCES `receitas`.`receita` (`id_receita`),
  CONSTRAINT `fk_AVALIAÇÂO_USUARIO1`
    FOREIGN KEY (`USUARIO_id_usuario`)
    REFERENCES `receitas`.`usuario` (`id_usuario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


-- -----------------------------------------------------
-- Table `receitas`.`usuario_publica`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `receitas`.`usuario_publica` (
  `id_publicacao` INT NOT NULL,
  `RECEITA_id_receita` INT NOT NULL,
  `USUARIO_id_usuario` INT NOT NULL,
  `data_publicacao` DATE NOT NULL,
  PRIMARY KEY (`id_publicacao`),
  INDEX `fk_CADASTRO_USUARIO_idx` (`USUARIO_id_usuario` ASC) VISIBLE,
  INDEX `fk_CADASTRO_RECEITA1_idx` (`RECEITA_id_receita` ASC) VISIBLE,
  CONSTRAINT `fk_CADASTRO_RECEITA1`
    FOREIGN KEY (`RECEITA_id_receita`)
    REFERENCES `receitas`.`receita` (`id_receita`),
  CONSTRAINT `fk_CADASTRO_USUARIO`
    FOREIGN KEY (`USUARIO_id_usuario`)
    REFERENCES `receitas`.`usuario` (`id_usuario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb3;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
