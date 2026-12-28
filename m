Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448937;
	b=k/j8V0nrEi86NziUJUgdVCyqeaSb48GBYLg/3MJBC04252LQ0e0fEvFY2sEDsKB+YeVe
	 qKOBTyfjnJ/QpRw1ImHq2oxXTobolvXp1UjD7pziEWBhc390PfKXB/QcwVC1boY9AWG+v
	 Ak6G4ZpMUOdTDOWxEP5/qNoMM7Q1/Oa8HgQX5RwjDbhH5LsX/0ImsKyPsQK2UoxWW6Q9m
	 tuHIyZ6k8aUfJIy1KAOmoCT8YHySw0f6/+QYK7SwELKwtQetkJV5hPorjoNEu28kEPCA/
	 JV+bMX5Z0L0Ow/nKsvBKHYi38xwlqE7ydRlPaturhvRxVbmuFSMiOh5UtsVHtPL83/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kf1OtIu71xli0RQ8BUU8hqRmh27B9S93N3Q5kve1Df4=;
	b=qzRVUk43BKVds54nLRTIuDIhYlXWVt8M40OqgfuXfp8ZQxAKh1MaZbXIA72QWlefR1OM
	 oeC0JGAld5tDK0VqAfA36XUJcT2NOufppqvGA6F0mX6m4fGM34yFf53EQNbacnenBXC70
	 p70go+98tQD8O6TjDR3eebeeGQ9CGnuMZNSogIXlBH+6yHuSG/fqPHFSLL/9WNcBtS49B
	 WQAlLgfGs62ylpk6qE6A28foqIOHIkmwagcJqkF7digqWOioI+bfkxRcZEj51U401TEHy
	 Viy6Nqv/qS/EhwSRVBs09eH71S/LXIPV4VBt1P56XKuKX2me7DeWPz7nBesBawMySnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjLEqYSk;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09914606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09914606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjLEqYSk
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so4081245e9.1
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 01:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448935; x=1799053735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kf1OtIu71xli0RQ8BUU8hqRmh27B9S93N3Q5kve1Df4=;
        b=WjLEqYSkXdcAhgR72tY3/ORvGRpL5kgtAJc04nmgY1ox/R6+GXNnYTwRqjiEwv/8l2
         65hrXtMtimqDoU5LRmPFTv0Ur0AVmTVUcPF5e51wO84JsP4UL0bB5JdPMPzbteXThn4B
         p/5GlzV8bj8NHN99s46xsvoswCVmfsvOhqLQqhAnPFtTGg489dSqtzZjJdVvneM093jB
         DgEsZYnNiVWLXhNWu5zwF7zK01z1wuixjJmaVvR12pGKQVlK6UTWOQeXOLkGOzBB71+d
         /3yWi1i5hLKzAdiVDrjwuGq9fTjR62TGnJ0xfE+MJ4eAOpsqUzJPXaAlkAJ7hoFzYGjW
         Mn+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448935; x=1799053735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kf1OtIu71xli0RQ8BUU8hqRmh27B9S93N3Q5kve1Df4=;
        b=YFKe4A7YMxpfPECEB1tRvDElCJT+pWkszuHQoAkRQAFmVjHjNhz5H97ffDMeVAbdKz
         N4Q99L4X7I5QKQ0WMfyXTZ34Eig4dKKh6Tw8A9gudpPLIoxLDZevX5S6KcSdYCCRnTjW
         KDluxAf9Uqmaek0ckIaiDPzVqpSpNZnqpt/g2PLX6X3OXIArFE5s7ptbQfTXs8yjrdk+
         tjT2I7xYMdcIkUAeiFcahIgRTQfouBXN6ko44bTv+MG7svP+ZO9ZvHOolg3ZWb6ODf6d
         50H5M/oEboPUuy8uAw5O+0tVbS8VNNMWCd3IlxmOJJg5AMtFP3rgnSz4xjsKnuYPlG3H
         TnXQ==
X-Forwarded-Encrypted: i=1; AL+hErHnCK+7VSkt9Pic5GN+gE9Wi+iZFQ4xhYekI+BdXFnH7XIUE8qLOj7a5Msnq8ysoJvSgBne7Zed1NEVzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWoZdQf1jtjO4FR783cHo62QePmm0rqN8HyQZMejRCQELIIrYM
	dooKR7Lim93DiNCE3Ai16ReE36aiu+sqWw6DgF7gnOEQEeJ0kRRgUt0K
X-Gm-Gg: AZFdTZeRGLR8lSkIe1bICfI/GmhQnaelfkApsy+DG9Xa+Mo6ue87ORccNeS49coQ9lO
	vPlHiE9nGOS6SR8Uz+iiRkBQCXQdUqv0BZ7rFsdvxzbpOuSObGvHST2Z17ccY1vGMF8zKdcAiX6
	JjnY+SVPl7+koNBcnKwKiNWuT54Dr3PXct4qTtDf1dUD8Ip508ASKw8VclcToz1zgFtZfFQ690w
	nQC9WRq9heJhUNvRND/jPB6UaXqM2+HlBgvyWVOc5OoXr248vGV090QyLOcEwWpZGrsuMHCU6LI
	fU/UZTi2gAExNLkc7qL8Nf3qSvsn8Nom8lLOgx2bawjA6c3rh5aZ0LyNEVtRQIJVTbW+weu3CXx
	OwgQuPWZ5BPmgLwX2PlLxmst0CVuUIJYLeoEr0Pz+Wq79s6gnQosSNjtiVMDNgpC7F7Lh7K9017
	GU4Pn5I4Du/u7xjcxgfotLUSp66ZbRonoYVQCJ9eEyAlI59cYNn16seKUUbYUxZaAcMjc73hKR1
	m+KuLUeXC0AzGEVCWjssDkNTcMZMqCD7Lly5OhA0C/XWLUnPii++55B2VzVec31sQMUObx0Be4y
	dxma6BaIoXUy6Bu06cET2Gj24aRFuDbxfry/bmp/nE3IgDvDQPzqxV8cZIAdb2HJYbSIEtEXTDH
	/Fh4LoDdhHwYKGsNKBGBi0OiX/k1Z4ZVU6nT0++glZOvtAppWtdx+fYF6/AiW0Q==
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdcf8d6318mr319506145e9.20.1798448935183;
        Mon, 28 Dec 2026 01:08:55 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db11:d00:9815:1039:7b73:d700])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm793541445e9.3.2026.12.28.01.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:08:54 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: Torstein Eide <torsteine+linux@gmail.com>,
	linux-btrfs@vger.kernel.org
Subject: Re: About future RAID56 + replace/scrub patches
Date: Mon, 28 Dec 2026 10:08:53 +0100
Message-ID: <20261228090853.486607-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <140f5c92-fb47-42bd-a288-05a703d7d9ca@suse.com>
References: <140f5c92-fb47-42bd-a288-05a703d7d9ca@suse.com>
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

Hi Qu,

sorry, that was too much from me, especially over the holidays. I did not
mean to trigger an immediate reply or review.

I will not post the RFC, and I will take a break from sending patches.
Nothing of what I sent is urgent, so please just leave it until you want to
look at it, or not at all.

Thanks for all your reviews. I have learned more than I expected.

I hope you still get some good days off with no btrfs in them.

Christoph
