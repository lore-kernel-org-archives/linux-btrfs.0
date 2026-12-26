Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275185;
	b=RJT+Od7wZvdtcMeH2g8fp4W0RR6ukP2FsOMoxxLjHu90GQPYC22x8tNMT382ad7Y7NKZ
	 i5cBJunQ4JmRM0yNOv8qg8JVlalvDXr0GeikZLxcEZ7HMReRTV0FCXIhoaVIGL3Vm4FEk
	 pAVk8m7IOkIi6QJbn3LE4YACMAbLlYuVEfY51JqyKux+oKAdZ2boE9EeKz+nk19ctsYwP
	 XLz5PmxYza7lS7dYeIKsNeisEuN/02NcciJCE2iuF6+PVho2MOJlXmglQKjezoHOTSbnG
	 OEbDGw+mkxeP5iIh5u5c8lu7b5/95p8DtII7m+EFbb6wttScioeU7vf4v4eXpcV3NZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=pG95TPREj+vsm/+pKssYvB9z5WbU8OHTVftGIE51XK0=;
	b=Ehuu0zWbxScrohst2sJk6mpbE2BOR5Z1TnyF6JFdHvyOW94/cOr9yYlOFtDGGlK8qV/S
	 FEpjNqWciEciM0Y2DyrSWjr3EL8j5Rovd3yx7qoDpVwmz7craStPSW2BW4zWXJe61s7zC
	 YN1OznhsD7vTXUU99nPge3t+0hoTodBGUfjTiULf424QjeqQMuJAfw1Ic9ZzFGFLjP3d5
	 GeH01UxeTaY4ekAxuT3BK7xwL5lLQWx304MFYSKfJ5PF3CL/CAEuVlIeawllRVeRvl3GD
	 WAyna5EUsRKc0SrJGA9vJ6ZWJpo5/pkQZE4T560awn+3dX4n+m0cxNVi4QoBCy8Pu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXGG6XeQ;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8F8606A33A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 08:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8F8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXGG6XeQ
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2480037a91.2
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 00:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798275184; x=1798879984; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pG95TPREj+vsm/+pKssYvB9z5WbU8OHTVftGIE51XK0=;
        b=gXGG6XeQLA3iBswgXgpAqicmRyx1oyYia+gWSlobGdJc5hCU6qmJJE8frnmqjCPaUr
         cWl1MU+0GL3LgMNyHKPhj7Gxj/QJEFkNl1c5GKo7TuyTtvJLXvDyacHMHrxruyoffX+i
         Pvs+MwtncQmO63aAQzEPT1IAP33bAggDCHldxWcdbPJUjsB1a2X7UgHZPRWy7iwuMHX8
         5oXH1wNlwNHkbzOvY6xEuNKuIQTkZumHqOP9C/I9KwG/jX1kcrvZPwEKwq1dpRaCFo3T
         7wDKos/YyvKxPYDB8E2wWYyQMmkFIWSfw8vmd7K6HwvZfKn0vHf56R1H3mTOIPymwryN
         M16Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275184; x=1798879984;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pG95TPREj+vsm/+pKssYvB9z5WbU8OHTVftGIE51XK0=;
        b=AAd79GSwhjbrOSoAQDgQI4SVN1ItoW2vBcQEnEIrCQUVULEkdWN1Plod0Ms+q3er2L
         0Fyioh11iBV4PdOtZk3IokElP/NHbREyc1KEQ0q5EyFPV3ReKb4QPQilB82l1s+DQ84W
         vNcGQHr7HJzJfoG4EqhguRTHVJLGZ5nZF5a1bEI18UZoxqpTjUkLarBCA3/imz3BaoGg
         VpFqZW1jnf2WVjb3+UvL5rKXj23savd9Xl4AzAyG4jHWYvk6R3ZOqIo6uTLeMgYerUXS
         y+s61wt/YOEXKkDtPQlV6nPUP9pcYKNJFa9BdGBhmsaY1w5CErzTarRf1dU55334BTrQ
         s7Sw==
X-Forwarded-Encrypted: i=1; AL+hErH3NomPMrQvZwmT875F0rAIQorroU0HNlNjkuXek4NazHY/89NhVdS2eODLTQm4fQ9/crKV8BrlX5PFaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhCduolPy0u9JHo5Nt1XLR6bh323iugQCUMc5BbAajPYgwQj20
	VMkwzjebWJS5ixLjfb0gW4YnNy+r1Y3USo7qqkh4T/M/RfrNwMPJ30MNaMf6VhOX
X-Gm-Gg: AZFdTZeJqh8I+x7eHkPTXl2ONNpmdS24ON5mjJDcjsfp3FRBgU1hYb6nWn+wjUKPdx/
	Pm/fREsEjjUTp40qOWU5+yDyUrrudyOBrxJLWzc+dTqIaCGX+Ss0g3Cs+W2rYP6gGGyGEZYybie
	rop13AO+kNjqmhVYenpKqESK9X98vdem2Hdgl0+HB/OK34SOZMSnByNfywrTAYhEgPGw5tdBhGa
	VI3bP5g2dC97lEhbCkE4yNnvyme297nudB5V6g8Zv3kpsQl44kbh7qEv5mNjxOjMqGXqi/ctM0z
	HZM7S1yeBS/zqG5PIUmstxuj4NCx4wNSiyhEAIqd8PP6d42pKw50IUDCx6ho0UeU/k1YwyT3fnE
	Lcm2mf84JYW1DrWTwcUR/pmXHzfSdxn5O/rjwLHT7JB946aSj5TSP0UWtA01qfQWUeapyil+kdS
	o6x/dQkJJ77uTypigCkaHJkO1fAau7+VN89XZxn1XZrEFDO//TY29RFxp0x2DVsRwG+Q5X1XPQ8
	Z7RY5XpmDMzp1vkrP8/KYkWHCLDolP45R7DgMpi7xLtg1/9dGSzi7RiaJ8YXYQosNc9kjj1jHLy
	kk4xqyw0a66DpQFeY7+Nze2eZxxaSsYKETxbcJrRELwMxY2MckN5yVoncA==
X-Received: by 2002:a17:90b:560b:b0:3bc:bbf:8ecf with SMTP id 98e67ed59e1d1-3bc0bbf9a1amr5935226a91.44.1798275183792;
        Sat, 26 Dec 2026 00:53:03 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3bba0b0f367sm27103870a91.4.2026.12.26.00.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:53:03 -0800 (PST)
Date: Sat, 26 Dec 2026 13:52:57 +0500
Message-ID: <6e8fd5585a12260e1f0bbb73b7b2eb66@gmail.com>
From: Umer Saleem <umer.saleem.lke@gmail.com>
Subject: Re: [PATCH 2/3] btrfs: scrub: do not rebuild healthy data stripes for
 replace -r
To: Christoph Berliner <caberliner@gmail.com>
Cc: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
In-Reply-To: <20261226064811.41427-1-caberliner@gmail.com>
References: <20261225170154.784839-1-caberliner@gmail.com>
	<20261225170154.784839-3-caberliner@gmail.com>
	<53e2c2dedb3db2a8dd4f4e2d05cd5976@gmail.com>
	<20261226064811.41427-1-caberliner@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Christoph,

Thanks for taking a look. Agreed, it's pre-existing and better as a separate fix.

Happy to test or review a patch for the RST path when you have one. Note that on zoned filesystems RST is required for RAID1/RAID10 data, in case that helps with the reproducer.

Thanks,
Umer
