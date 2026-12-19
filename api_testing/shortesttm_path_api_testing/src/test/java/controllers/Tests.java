package controllers;

import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import io.restassured.RestAssured;
import io.restassured.response.Response;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import org.testng.Assert;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

public class Tests {
  @BeforeClass
  public void setup() {
    RestAssured.baseURI = System.getProperty("base_url");
  }

  private void validateBody(Response response, String testCaseName) throws IOException {
    String bodyAsString = response.getBody().asString();
    String expectedBodyAsString = Files.readString(Path.of(
            "src/test/resources/expected_bodies/" + testCaseName + ".json"),
        StandardCharsets.UTF_8);
    JsonElement body = JsonParser.parseString(bodyAsString);
    JsonElement expectedBody = JsonParser.parseString(expectedBodyAsString);

    Assert.assertEquals(body, expectedBody);
  }

  private void getShortestPathHappyPath(String startingStation, String destinationStation,
                                        String testCaseName) throws IOException {
    Response response = getResponseForShortestPath(startingStation, destinationStation);
    int statusCode = response.getStatusCode();

    Assert.assertEquals(statusCode, 200);
    validateBody(response, testCaseName);
  }

  private Response getResponseForShortestPath(String startingStation, String destinationStation) {
    String SHORTEST_PATH_CONTROLLER_PATH = "/shortest_path";
    return RestAssured.
        given().
        queryParam("startingStation", startingStation).
        queryParam("destinationStation", destinationStation)
        .get(SHORTEST_PATH_CONTROLLER_PATH);
  }

  @Test
  public void getShortestPathOneTransferHappyPath() throws IOException {
    getShortestPathHappyPath("LAURIER", "CHARLEVOIX",
        "getShortestPathOneTransferHappyPath");
  }

  @Test
  public void getShortestPathTwoTransfersHappyPath() throws IOException {
    getShortestPathHappyPath("ACADIE", "ANGRIGNON",
        "getShortestPathTwoTransfersHappyPath");
  }

  private void getShortestPathExceptionThrown(String startingStation, String destinationStation,
                                              String expectedErrorMessage) {
    Response response = getResponseForShortestPath(startingStation, destinationStation);
    int statusCode = response.getStatusCode();

    Assert.assertEquals(statusCode, 400);

    String bodyAsString = response.getBody().asString();

    Assert.assertEquals(bodyAsString, expectedErrorMessage);
  }

  @Test
  public void getShortestPathSameLine() {
    getShortestPathExceptionThrown("RADISSON", "ATWATER",
        "Provided stations are on the same line");
  }

  @Test
  public void getShortestPathInvalidStation() {
    getShortestPathExceptionThrown("RADISSONN", "ATWATER",
        "At least one of the provided stations is invalid");
  }
}
