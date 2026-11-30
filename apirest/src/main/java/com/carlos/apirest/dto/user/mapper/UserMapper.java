package com.carlos.apirest.dto.user.mapper;

import com.carlos.apirest.config.APIConfig;
import com.carlos.apirest.dto.role.RoleDTO;
import com.carlos.apirest.dto.user.UserResponse;
import com.carlos.apirest.models.Role;
import com.carlos.apirest.models.User;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class UserMapper {

    public UserResponse toUserResponse(User user, List<Role> roles) {
        List<RoleDTO> rolesDTOS = roles.stream()
                .map(role -> new RoleDTO(role.getId(), role.getName(), role.getImage(), role.getRoute()))
                .toList();

        UserResponse response = new UserResponse();
        response.setId(user.getId());
        response.setName(user.getName());
        response.setLastname(user.getLastname());
        response.setPhone(user.getPhone());
        response.setEmail(user.getEmail());
        response.setRoles(rolesDTOS);

        if(user.getImage() != null) {
            String imageUrl = APIConfig.BASE_URL + user.getImage();
            response.setImage(imageUrl);
        }

        return  response;
    }

}
