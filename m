Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295391;
	b=KgviNGn62rol+TUjzJnFDfYW+ycbYZ7OiEh8UUIPLY05VCYWR7RmDv06gRFxJcity0JK
	 O846JgAWopLARsxEVxcz/PJMpC0J26S/qCOc4jkEvc0+cCXW/KBbUylI98ZpdvFULOnRa
	 vJh2twoFXvcfrqCbtbJjOMeV7Q+iXuGR47jp13JTtqNQRWubmKhkNBMj8kkU8vZc4SVRd
	 jFEZcp2W5R/K+cO6n0V5z93J5/azKmwMOKBEZneTysxwhXq3I0Ozv9rpxRAC7/OccvPww
	 XzRLnixRnBx1UI0Rj4O7T5dAmV/F5liKc7JNOJINAwzYiGelkWLM4zmLvrsdu7KyZwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OK2QagyFaZP9ogOyfs0WDIaLaCO2cnoLB9qRE3o3MEQ=;
	b=RJFEAPPKLFvrP2Kjs6Yhv6frvR19fuV6XBONMNfBtRc0uH7OVhfgM2FApia9eTf35mUF
	 4vtlj+l1xgRXRziYTnJxkUWb1SnxEo7u79zozxtiPygR+mbkVbT2xfL7jqPCieNhIvGZv
	 hPi3o0FV2J5EMxSf6Ua1qbUg1JdIT7Pgr0XV+gYHldfrIh/IjzHT4LklYP51IAUelyXX7
	 4nmDMh14JYzd5H31hk9/FTDMV9+Jzv6JlMBtCFIN4bBrhVFoE/jQNIE/e8KxaTzFxo2K/
	 kE79PPSBOK5BYyWByCkIFWeAUkRvD23sNhPsv5Wlt1BMOsIIp2FBHTHM8NQ7Fb+oMPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ULZO5jj;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61466606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 14:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61466606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ULZO5jj
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso35174015e9.0
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 06:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295390; x=1798900190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OK2QagyFaZP9ogOyfs0WDIaLaCO2cnoLB9qRE3o3MEQ=;
        b=0ULZO5jjltRqmz83tODAoPA7FXge3T9XITvAnZyP0+xkOetZpLMzgKS1irLKLDGIyY
         JkhKREntmHUdBl9/TmFDgYtLWHNxs0iQOdc+izdaNRsjNMHLuKy/bAmjTbPkgeCig5QN
         kR2BZvw3lU8l0r5JH9liMQQT1bXocpydyBSb8FozXIs+BbtpeNOdyWPhtYYuBdHH1duV
         wX7iCJbC7cDj8yBm2fALnoe/01vnbchpeHMIMB4ugWC42Uw6o/If8xsXvJ3Do6cA2ZtM
         0FS5ZZkXcbrhHV+5/GAfQ/hh9Vj3zY3AY2ojho/pW8p/20Ve+eTylmPxPcMbDgSNTUhh
         IZwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295390; x=1798900190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OK2QagyFaZP9ogOyfs0WDIaLaCO2cnoLB9qRE3o3MEQ=;
        b=kM9FMqRm0uGZVI7D3hAwf5A/sWmyz5Sl5NqSfRXdaI7yDHHU5PmBBKnMjLsfkF6qUl
         SAZm1UjTCmJvCAQ4QfAfgI1pDIWI8Ne3uYVL4wBHzOKbCZXlJY1mO2+d+GNqrz9Bf1Qc
         LGB4goaL0HJGsWjoGd2JCTGMF31P2mc6W5RnJs7IarGLLdmPNNLLUxk3c1wsXUHjuzan
         J31nDFr5Y4ZH8+lXI82dTWQRYptBcaY3bXXpcLIEq4pIfxsOXSDwrTUt1/skmt+F1ocp
         E1Eku1XKM1QuGxOQN1BN9cq6wP/fPIttlWNEj63iQm2N029gRmnkJ35VZDC13Vx2CKAZ
         ihEA==
X-Forwarded-Encrypted: i=1; AL+hErFcolLQfn9irfSnGOGRYmFGRoLyoMfcW/vUAsL7/PXpAKKv06JCrnUNEVpb7iiurFHsUUiw/DS4ehz3MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcgtEjhOv4XSGqksxHJ9b9/yYUR647n4vfImhovVUAhQ4FTYql
	gqxZOp53yGBTpZG4Wc/T2KCBA5jRVqxcpf5bX9tq6ro1FPchD/4nI1z1
X-Gm-Gg: AZFdTZdtBKDG06LamA8ykQ9b9/Tqcj0kAACQgEPX+dU/8sBcV1AVnz31Hf1r84aX7+I
	1UZR6FH9trhax4+7x4XBEyQ0KEr34QdHGqvvoL4XocwtUm2kI7x187sQ0jz66P7lo7OlvP0evRH
	zDoNNdFCNoEtWlIY2wTWnGPz51SuEpeK3RxKuf2+q8b8ZLygAP1LeluUvkH1YWfgJQUW8odJ6kk
	eBLWof78SIG+kQbwQCN519hsZLR6zf9PCIst+IbV5aiUZK7/IwnrEIh7YmkNzBM8+2S3FgyYLEk
	+ZwylHT+oXIQ25yzxTBL29pxHUdTq91+7LlgNSYHISRBCq34JN225xdeb5cKBQxiv7IiVL38wcH
	LHvvIN4P27AhNYbbmkXIQSrPwTgykdRzr9Zp8hQUUrzJZKR295WwuLuRAJw0QMVthDexE5pXnMy
	ghGfRU31lyuDHll8sssdxWTWhXDY5R8VYQSCdeOGSpQqNB8+2oMoeAlJ58PDl1wSYXzvdXQk3jW
	qExdbtH/j2PUfCSTwk/oODnh+SHpFiuEQU5o0GoMHCpk0jPWAXPlSihc4+1hdIOj6rHc0GW7/Xv
	J6BIVAPHwAFuAtnC3m/EwAWbgtKhy8BUecV5yo2Ldb8Ci5Retu2Gk61NKgKOgRs8PYsTv6eLkz0
	dP19DuYxK6tzjtiDRtfZ4xOqm6FKIZSU4etFOIwfPKg==
X-Received: by 2002:a05:600c:3501:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bdccf635a4mr295445555e9.15.1798295389564;
        Sat, 26 Dec 2026 06:29:49 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db35:e900:eab3:9fca:8314:a338])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm22562031f8f.11.2026.12.26.06.29.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:29:48 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Umer Saleem <umer.saleem.lke@gmail.com>
Cc: Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 2/3] btrfs: scrub: do not rebuild healthy data stripes for replace -r
Date: Sat, 26 Dec 2026 15:29:47 +0100
Message-ID: <20261226142947.15287-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <afba7b0a0d030b76b3cb5fc6ee2037b4@gmail.com>
References: <afba7b0a0d030b76b3cb5fc6ee2037b4@gmail.com>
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

Hi Umer,

thanks a lot for testing! I will add your Tested-by, and a note to the
script that it needs devices of at least 512M.

br
Christoph
