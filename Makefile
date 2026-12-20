javadoc:
	cd backend/shortesttm_path && mvn clean javadoc:javadoc -Dcheckstyle.skip=true

checkstyle-backend:
	cd backend/shortesttm_path && mvn clean package -DskipTests -Dmaven.javadoc.skip=true

cov-backend:
	cd backend/shortesttm_path && mvn clean verify -Dmaven.javadoc.skip=true -Dcheckstyle.skip=true

cov-frontend:
	cd frontend/shortesttm-path && npx ng test --watch=false --browsers=ChromeHeadless --code-coverage \
	| grep "Lines        :" | cut -d ':' -f 2 | cut -d '%' -f 1 | cut -d ' ' -f 2 | awk '{ if ($$1 < 80) exit 1 }'

api-tests:
	cd api_testing/shortesttm_path_api_testing && mvn clean test -Dbase_url=$(base_url)

run-backend:
	cd backend/shortesttm_path && ./mvnw spring-boot:run

run-backend-nohup-background:
	cd backend/shortesttm_path && chmod +x mvnw && nohup ./mvnw spring-boot:run > backend.log 2>&1 &

wait-for-api:
	bash wait_for_api.sh

run-frontend-nohup-background:
	cd frontend/shortesttm-path && nohup ng serve > frontend.log 2>&1 &

wait-for-frontend:
	bash wait_for_frontend.sh

run-e2e-tests:
	cd e2e_testing && npx cypress run --browser chrome

api-load-testing-html-report:
	cd performance_testing/load_testing/api && jmeter -n -t test_plan.jmx -l results.jtl -e -o report

wait-for-deployments:
	bash wait_for_deployments.sh $(api_key) $(frontend_service_id) $(backend_service_id)

deployment-is-live:
	curl -H "$(auth)" "$(deploy_url)" | grep -q "live"

deployments-are-live:
	make deployment-is-live auth=$(auth) deploy_url=$(frontend_url) && deployment-is-live auth=$(auth) deploy_url=$(backend_url)