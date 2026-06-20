package it.converger.academy.rubrica.dao;

import java.util.List;

import it.converger.academy.rubrica.model.Contatto;
import jakarta.persistence.EntityManager;

public class ContattoDao {

    public void save(Contatto contatto) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(contatto);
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

    public Contatto findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.find(Contatto.class, id);
        } finally {
            em.close();
        }
    }

    public List<Contatto> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("select c from Contatto c", Contatto.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Contatto update(Contatto contatto) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Contatto merged = em.merge(contatto);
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
            Contatto entity = em.find(Contatto.class, id);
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

    public List<Contatto> findByRubricaId(Long rubricaId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("select c from Contatto c where c.rubrica.id = :rubricaId", Contatto.class)
                    .setParameter("rubricaId", rubricaId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Contatto> findByNomeOrCognome(String searchTerm) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em
                    .createQuery("select c from Contatto c where c.nome like :term or c.cognome like :term",
                            Contatto.class)
                    .setParameter("term", "%" + searchTerm + "%")
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Contatto findByEmail(String email) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            List<Contatto> results = em.createQuery("select c from Contatto c where c.email = :email", Contatto.class)
                    .setParameter("email", email)
                    .getResultList();
            return results.isEmpty() ? null : results.get(0);
        } finally {
            em.close();
        }
    }

    public List<Contatto> findByGruppoId(Long gruppoId) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em.createQuery("select c from Contatto c join c.gruppi g where g.id = :gruppoId", Contatto.class)
                    .setParameter("gruppoId", gruppoId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Contatto> findByTelefono(String telefono) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            return em
                    .createQuery("select c from Contatto c where c.telFisso like :tel or c.telMobile like :tel",
                            Contatto.class)
                    .setParameter("tel", "%" + telefono + "%")
                    .getResultList();
        } finally {
            em.close();
        }
    }
}