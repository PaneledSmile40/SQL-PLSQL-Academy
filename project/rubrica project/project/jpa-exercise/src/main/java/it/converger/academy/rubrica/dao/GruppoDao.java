package it.converger.academy.rubrica.dao;

import java.util.List;

import it.converger.academy.rubrica.model.Gruppo;
import jakarta.persistence.EntityManager;

public class GruppoDao {

    public void save(Gruppo gruppo) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(gruppo);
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

    public Gruppo findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.find(Gruppo.class, id);
        } finally {
            em.close();
        }
    }

    public List<Gruppo> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("select g from Gruppo g", Gruppo.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Gruppo update(Gruppo gruppo) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Gruppo merged = em.merge(gruppo);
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
            Gruppo entity = em.find(Gruppo.class, id);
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

    public List<Gruppo> findByRubricaId(Long rubricaId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("select g from Gruppo g where g.rubrica.id = :rubricaId", Gruppo.class)
                    .setParameter("rubricaId", rubricaId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Gruppo> findByNome(String nome) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("select g from Gruppo g where g.nomeGruppo like :nome", Gruppo.class)
                    .setParameter("nome", "%" + nome + "%")
                    .getResultList();
        } finally {
            em.close();
        }
    }
}