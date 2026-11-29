package com.uade.grandprixtracker.config;

import com.uade.grandprixtracker.shared.exception.ResourceNotFoundException;
import jakarta.xml.soap.MessageFactory;
import jakarta.xml.soap.SOAPConstants;
import jakarta.xml.soap.SOAPException;
import java.util.List;
import java.util.Properties;
import javax.xml.XMLConstants;
import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.io.ClassPathResource;
import org.springframework.ws.config.annotation.EnableWs;
import org.springframework.ws.config.annotation.WsConfigurer;
import org.springframework.ws.server.EndpointInterceptor;
import org.springframework.ws.soap.saaj.SaajSoapMessageFactory;
import org.springframework.ws.soap.server.endpoint.SoapFaultDefinition;
import org.springframework.ws.soap.server.endpoint.SoapFaultMappingExceptionResolver;
import org.springframework.ws.soap.server.endpoint.interceptor.PayloadValidatingInterceptor;
import org.springframework.ws.transport.http.MessageDispatcherServlet;
import org.springframework.ws.wsdl.wsdl11.DefaultWsdl11Definition;
import org.springframework.xml.xsd.SimpleXsdSchema;
import org.springframework.xml.xsd.XsdSchema;

@EnableWs
@Configuration
public class SoapWebServiceConfig implements WsConfigurer {

    @Bean
    public ServletRegistrationBean<MessageDispatcherServlet> messageDispatcherServlet(ApplicationContext applicationContext) {
        MessageDispatcherServlet servlet = new MessageDispatcherServlet();
        servlet.setApplicationContext(applicationContext);
        servlet.setTransformWsdlLocations(true);
        return new ServletRegistrationBean<>(servlet, "/ws/*");
    }

    @Bean(name = "events")
    public DefaultWsdl11Definition defaultWsdl11Definition(XsdSchema eventsSchema) {
        DefaultWsdl11Definition definition = new DefaultWsdl11Definition();
        definition.setPortTypeName("EventsPort");
        definition.setLocationUri("/ws");
        definition.setTargetNamespace("http://uade.com/grandprixtracker/soap/events");
        definition.setSchema(eventsSchema);
        return definition;
    }

    @Bean
    public XsdSchema eventsSchema() {
        return new SimpleXsdSchema(new ClassPathResource("xsd/events.xsd"));
    }

    @Override
    public void addInterceptors(List<EndpointInterceptor> interceptors) {
        PayloadValidatingInterceptor validatingInterceptor = new PayloadValidatingInterceptor();
        validatingInterceptor.setXsdSchema(eventsSchema());
        validatingInterceptor.setValidateRequest(true);
        validatingInterceptor.setValidateResponse(false);
        interceptors.add(validatingInterceptor);
    }

    @Bean
    public SaajSoapMessageFactory messageFactory() throws SOAPException {
        System.setProperty(XMLConstants.ACCESS_EXTERNAL_DTD, "");
        System.setProperty(XMLConstants.ACCESS_EXTERNAL_SCHEMA, "");
        System.setProperty(XMLConstants.ACCESS_EXTERNAL_STYLESHEET, "");

        MessageFactory jakartaMessageFactory = MessageFactory.newInstance(SOAPConstants.SOAP_1_1_PROTOCOL);
        SaajSoapMessageFactory factory = new SaajSoapMessageFactory(jakartaMessageFactory);
        factory.afterPropertiesSet();
        return factory;
    }

    @Bean
    public SoapFaultMappingExceptionResolver exceptionResolver() {
        SoapFaultMappingExceptionResolver resolver = new SoapFaultMappingExceptionResolver();

        SoapFaultDefinition defaultFault = new SoapFaultDefinition();
        defaultFault.setFaultCode(SoapFaultDefinition.SERVER);
        defaultFault.setFaultStringOrReason("Error interno procesando la solicitud SOAP");
        resolver.setDefaultFault(defaultFault);

        Properties errorMappings = new Properties();
        errorMappings.setProperty(IllegalArgumentException.class.getName(), SoapFaultDefinition.CLIENT.toString());
        errorMappings.setProperty(ResourceNotFoundException.class.getName(), SoapFaultDefinition.CLIENT.toString());
        resolver.setExceptionMappings(errorMappings);
        resolver.setOrder(1);

        return resolver;
    }
}
