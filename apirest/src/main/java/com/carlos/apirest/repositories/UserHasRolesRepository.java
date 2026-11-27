package com.carlos.apirest.repositories;

import com.carlos.apirest.models.UserHasRoles;
import com.carlos.apirest.models.id.UserRoleId;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserHasRolesRepository extends JpaRepository<UserHasRoles, UserRoleId> {
}
