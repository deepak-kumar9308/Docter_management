package com.deepak.dao;

import com.deepak.model.Appointment;
import com.deepak.util.HibernateUtil;
import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class AppointmentDAO {
    public void saveAppointment(Appointment appt) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(appt);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }
    
    public List<Appointment> getAppointmentsByPatient(int patientId) {
    try (Session session = HibernateUtil.getSessionFactory().openSession()) {
        return session.createQuery("FROM Appointment WHERE patient.id = :pid", Appointment.class)
                      .setParameter("pid", patientId).list();
    }
}

public List<Appointment> getAppointmentsByDoctor(int doctorId) {
    try (Session session = HibernateUtil.getSessionFactory().openSession()) {
        return session.createQuery("FROM Appointment WHERE doctor.id = :did", Appointment.class)
                      .setParameter("did", doctorId).list();
    }
 }
}