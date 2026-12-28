Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446939;
	b=JUiDeLVAQzBxF319ljYpxLydzntkBIHUC8jtS8Ug22WnX/fx1aBmR6soxxZtce7h8gL0
	 f0XaePu5QNOT5AvOzqqMvUCf5z35tAr7XsfOz2nDfgBFwbokSRFEs2+u4035CUeSdHdY2
	 m9l1ngOknvixIdhtfHXcZKa0cWHZxBbUNHUyom2/uZ9XcVPFyfuEhq7Df8AM+zuDyMvJB
	 mMtMLDKRXe8IcVSvXUI9mt8iXRwS/A7hqY/CiuKGuxPKmW9fiG0aq0Pr0ruAWRWubgAoJ
	 VbB3a4vID7isvpjqoB6/kQFqCyObNtvqbsDMpMKAi038YcUZz8JzHWvov6cVeM4x7pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9MOFNakAX+5mY4PvHj1McaTk2Np9xKIEXiHZmT9EsJA=;
	b=WyoGLxBOoIuw9LElMXspPFm3fmfzHtO24B9DNQd05TYmUXihne2QWr8q1XDeclJKT7aa
	 JlEjturRikAFeSHjv+Wc7jcSKIaRWVmQSkfF00r0FPwq05EUH7KUq3afp1QViZ2JLnL0I
	 eDMHq+Z9vsrF6hT5ZP7c2BIBqr4RasP9TIWnk0cj5oI3yhl3f73tLh89KijTRy6ocK8EO
	 26GU2u97a8ryXRRev70RCNDc8ABnv5DrjPLqGlZN4YN2gQJXZ9DMrZs9cq7lAx8qOeu0y
	 MScnpFhKa1Y84AnYK5mEx+aA5OedVIBNg3XqeJ9TwXXBwZJHU2JeBjqk6W5xBhDBoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfGlsFnU;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51205606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 08:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51205606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfGlsFnU
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so45785445e9.3
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 00:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446938; x=1799051738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MOFNakAX+5mY4PvHj1McaTk2Np9xKIEXiHZmT9EsJA=;
        b=jfGlsFnUUoOUs1GIXQLHwOtpTJ6smDRpo2DDIhVjrWKt7OBL8F5Ur3LKRGgsPsE5Oc
         M+9ciVLxBVsnQRCilOVW8AecyqVnVCWkbg9np6frFliWTm2J35P46/Kn4WJBjChKuM4O
         7EPQL/64Cp5T744xKsAxhJg18+mxedR1BqUJUj9Jlldm59cF0E4m1YVR89quH45qFJkx
         3wcYAdOwXJtz4k2noPIPMA46HdSAVo1ynN1g4curukuDIoJS9xPELwaeKFFEM2ON9fKB
         EPTOQ+i0vvZtBKTy30EWB80Xki1mi/utf1aiaJvTrsUp0dT1qWUezwCI5kmiY83tKYi6
         9qFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446938; x=1799051738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MOFNakAX+5mY4PvHj1McaTk2Np9xKIEXiHZmT9EsJA=;
        b=TFvCvZ4gyVBzV0rEfPzPpsY2TbBeuDW80hInGl3fL5A3GGgPyRVwmsjq2UcelQIoBP
         LjWuamQemEDIKBqeZj29Pw9UjXa2X9MW/APr5zCaE9xt0pM+puewj8WS21ITrhEAQ+YO
         Falm1eil4/LLsh9Lpigw8YLl9OA4sATuboVzpiBlHG/QyR3yTJ5E8xEIMXHGmvnZgvh8
         LGoe9bDv+LjiY2AJzjnx+Nx5q+J8lhLn32ddyb603DMe0oslyPusvfYMfuwpfnn7uayL
         vWl1i2voNa9QUs2AAtwjqBImMR3F9f+BZohwCEoXqXEl1upukk+LZLcB5PIy7QPA1S6r
         PbmQ==
X-Gm-Message-State: AB4q+uE73RwY3ushqE24DbNHNrpUpLy7PQAGPc2Q1zYjj6KucozOknfo
	dfoqxydpURw8BZb/9irbARHnN+V+gIphnR4u1KyU/0dp4AhCdUjeZWK9
X-Gm-Gg: AZFdTZdlQjPetjPjb1YT5ducrLBDLJU7NW269WA6l2YxBANJ+jjvYjda+xiaW/XrqPw
	4WpauWWvOueHCupu+ovuAiMRcvUz6tGiT/4WDfdqDd4doddgcrrAcJ8kj7fCOZMYARcah5wfmS1
	DB5yApV5G56j2fh3+aWfQ6HA0DAhDTVkCS80eeWvOk2u/0bEgy+K9RaozpcImNyvdguHvrqUOCP
	pr7PkrADzZMC2GXG+UsZcuFRvpb7qrUPESCJXMEWQRy64eRjkG4wN7YulTuv5Mai9DKAWjZrr9R
	b6Gds7frGm/+r5Zh8LVPY8OS2KqBl9Ui28IExElRwF+eVKG9KuwpDsD8W1N+h1vvmHmOCVyDKFj
	noVGosX+fg0z3DrqIWbpgxP3ER4Jt/dGl4Jt8cgB5pSNlyxrGnL9mBlj58ECsd8/sueuu2XXu1u
	h+qPxQNmTuCt5ss1Mtleh4ZV8uQvGq5gaSooJMqv+k075loX7nwrFRNpQDhNQ92HicHFiCGFY2K
	T8QCKSv4aBPt7kuZ88Cjzc8kwRzLdI/lCNVatcGpGzJ6GKmve/kMEAvJNcTxVrrD89Ou+zV8/n5
	It9OY5eAZx8vICFGL9vldPMoKBD3+HoaiAjwPC4xQSMtoBKYH5dkLkrjwREzmzvY3iupHcOUh4o
	7kK9xoSZTW7qz8HhbVlNTNuMxb6gKreDabIDLZXMg
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdcf8ce606mr283993745e9.20.1798446937556;
        Mon, 28 Dec 2026 00:35:37 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db11:d00:9815:1039:7b73:d700])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm35455408f8f.16.2026.12.28.00.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:35:37 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Torstein Eide <torsteine+linux@gmail.com>,
	Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: About future RAID56 + replace/scrub patches
Date: Mon, 28 Dec 2026 09:35:36 +0100
Message-ID: <20261228083536.376545-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <1e70c733-ba0d-4051-b8ab-fd6d28419c24@gmail.com>
References: <1e70c733-ba0d-4051-b8ab-fd6d28419c24@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Torstein, hi Qu,

sending 1, 4 and 7 separately sounds good to me.

I also have a prototype for the write hole, and the COW part is the same
idea: no new data in a full stripe that has live data. It has 12 patches with
about 2000 lines, and does not change the on-disk format. NOCOW and prealloc
writes are simply done as COW on RAID56, so there is no journal, but the
advantages of NOCOW are lost.

I could post it as an RFC when my tests are done. Qu, I understand that the
current RAID56 stays discouraged and that this will probably not be merged,
so it would only be for reference.

But RST and VSL have no release date yet, and until then there are existing
filesystems with RAID56. I think it is good to have the patches in public:

- for users who want to apply them to their own or an older kernel
- to keep the data safe until it is moved to a new filesystem, no matter
  which format that will be

Torstein, maybe your journal can go on top of it, for users who need real
NOCOW? Then we do not have two versions of the same thing.

Would that be fine for you both?

Thanks,
Christoph
