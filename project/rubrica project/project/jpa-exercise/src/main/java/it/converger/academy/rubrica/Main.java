package it.converger.academy.rubrica;

import it.converger.academy.rubrica.dao.ContattoDao;
import it.converger.academy.rubrica.dao.GruppoDao;
import it.converger.academy.rubrica.dao.JpaUtil;
import it.converger.academy.rubrica.dao.RubricaDao;
import it.converger.academy.rubrica.model.Contatto;
import it.converger.academy.rubrica.model.Gruppo;
import it.converger.academy.rubrica.model.Rubrica;

public class Main {
    public static void main(String[] args) {
        System.out.println("=== Test DAO - Find by ID === ");

        // Inizializza i DAO
        RubricaDao rubricaDao = new RubricaDao();
        ContattoDao contattoDao = new ContattoDao();
        GruppoDao gruppoDao = new GruppoDao();

        try {
            // Test 1: Find Rubrica by ID = 1
            System.out.println("\n1. Test findById per Rubrica (ID=1):");
            Rubrica rubrica = rubricaDao.findById(1L);
            if (rubrica != null) {
                System.out.println("   Trovata rubrica con ID=1, data di ultima modifica: " + rubrica.getLastUpdate());
            } else {
                System.out.println("   Nessuna rubrica trovata con ID=1");
            }

            // Test 2: Find Contatto by ID = 1
            System.out.println("\n2. Test findById per Contatto (ID=1):");
            Contatto contatto = contattoDao.findById(1L);
            if (contatto != null) {
                System.out.println("   Trovato contatto: " + contatto.getNome() + " " + contatto.getCognome());
            } else {
                System.out.println("   Nessun contatto trovato con ID=1");
            }

            // Test 3: Find Gruppo by ID = 1
            System.out.println("\n3. Test findById per Gruppo (ID=1):");
            Gruppo gruppo = gruppoDao.findById(1L);
            if (gruppo != null) {
                System.out.println("   Trovato gruppo: " + gruppo.getNomeGruppo());
            } else {
                System.out.println("   Nessun gruppo trovato con ID=1");
            }

            System.out.println("\n=== Test completato ===");

        } catch (Exception e) {
            System.err.println("Errore durante i test: " + e.getMessage());
            e.printStackTrace();
        } finally {
            // Chiude l'EntityManagerFactory
            JpaUtil.shutdown();
            System.out.println("\nRisorse JPA chiuse.");
        }
    }
}