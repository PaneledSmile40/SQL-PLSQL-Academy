package it.converger.academy.rubrica.dao;

import java.util.List;

import it.converger.academy.rubrica.model.Rubrica;
import jakarta.persistence.EntityManager;

public class RubricaDao {

    public void save(Rubrica rubrica) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(rubrica);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public Rubrica findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.find(Rubrica.class, id);
        } finally {
            em.close();
        }
    }

    public List<Rubrica> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("select r from Rubrica r", Rubrica.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Rubrica update(Rubrica rubrica) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Rubrica merged = em.merge(rubrica);
            em.getTransaction().commit();
            return merged;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void deleteById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Rubrica entity = em.find(Rubrica.class, id);
            if (entity != null) {
                em.remove(entity);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }
}