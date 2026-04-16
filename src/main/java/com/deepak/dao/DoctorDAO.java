package com.deepak.dao;

import com.deepak.model.Doctor;
import com.deepak.util.HibernateUtil;
import org.hibernate.Session;
import java.util.List;
import org.hibernate.Transaction;

public class DoctorDAO {
    public List<Doctor> getAllDoctors() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Doctor", Doctor.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public Doctor getDoctorByUserId(int userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Doctor WHERE user.id = :uid", Doctor.class)
                          .setParameter("uid", userId)
                          .uniqueResult();
        }
    }
    
    public void saveDoctor(Doctor doctor) {
    Transaction transaction = null;
    try (Session session = HibernateUtil.getSessionFactory().openSession()) {
        transaction = session.beginTransaction();
        session.persist(doctor);
        transaction.commit();
    } catch (Exception e) {
        if (transaction != null) transaction.rollback();
        e.printStackTrace();
    }
}
    
    public void updateDoctor(Doctor doctor) {
    Transaction transaction = null;
    try (Session session = HibernateUtil.getSessionFactory().openSession()) {
        transaction = session.beginTransaction();
        session.merge(doctor); // Hibernate 6 uses merge for updates
        transaction.commit();
    } catch (Exception e) {
        if (transaction != null) transaction.rollback();
        e.printStackTrace();
    }
}
}