Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015411;
	b=bEj6JY0/Sd7vH8XALR484uPv4vpA234cM1K92ovNcBU9Ad0q7+Pok5Hmr70tSWSuVM0N
	 5tWfCQ9oyqoXHZ64yq6NH1O8aE4FxDPe4TMI6TOLLcjnADTjwab5Gf0aGaOUeeiwz1OJK
	 5H3uAPdbMwVc9eYda5Nir6lOPkEJJwwD4LbkSaoGjnbjeCDxJD+3YtB6QfbMBgHxrp/DE
	 ylnItt889F3S8QcD1GFrWi3T6vRZDGi4wYjgz0AMBBvyEP9BdejpjDbxUOTg9GC+hOtOD
	 f4JRoK9Kdc9/fjqmyhny51ZE3Iw6bM8Pe4Vf/aNK9CKioIUBWU/yP0jK9mZk5+rJmBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FxmREItYZi0PMB1Zn6TqQSw04eQTgIOKBRZiQ3G9kl0=;
	b=5fIlu5ytixN3sz76jURPNRh/S3LFUnfjUJG7hWwKRySPiLUVlWY2GDoIe3j4ctASSyQt
	 1AxzK7UcJpAY9cPDdOb12VfOUmRqgvpftD/J0nLuffGmswcfyuUrnOBoA7rcY52zO9Hbm
	 ghqR8Tm9WAu/Jg+o8Fe0YC8YsNDKMTnJSfnRStyflyy1ckGVfjR0SBX67KA17ukFeoUm7
	 feWYDNp1ytE7r53TNLsxBRqUGRmhMVHBD3HAoFYZPf6ccaMvNzraaktvHTOwrlVR9xTOX
	 j8zkoA5ZgkfUtiAuuEvKhibakNBs5Igz419L650mV6oYf3Tr6CYsm14Uj9zFIMzVR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgdASOSN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953E1606A33C;
	Fri, 11 Dec 2026 18:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgdASOSN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F121F0156F;
	Fri, 11 Dec 2026 18:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015411;
	bh=FxmREItYZi0PMB1Zn6TqQSw04eQTgIOKBRZiQ3G9kl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UgdASOSN3Ng4tivGtHo6+hYG05bXh6h2Iy708jUj/mgo+uMSQS1CVcAE1+XaTQoxj
	 3qnXUIB9esnQlCB4qlEKFminVzqxpVHMmmtSs3PJfErG1OvbTBqtSTnmfk18aywHIG
	 8UIcToDb07PkwgbCqj/ntiVnqPJuxW5ZM7FY2P8Gg2ALXfOrSVYsTwqUwrhChIcCx8
	 couWWGtGCEDYG9HcggKwsHQx1xWh1Qrps5e/dALTmsj/7Tr/z35Pi7F38jC2r7yfO3
	 GRCgjz3svKn8gEfJAV+mcOU19UvFD05NPpC5Ylr/gItdUdm1g3G7Nmy1TJv+RiB04D
	 06bpx2lVyefSw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	FAN YE <fy15309206903@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Jon Maloy <jmaloy@redhat.com>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
Date: Fri, 11 Dec 2026 13:56:22 -0500
Message-ID: <2026-12-11-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-btrfs-tipc-61b-v1-0-e04d65f24c25@certik.com>
References: <20261211-btrfs-tipc-61b-v1-0-e04d65f24c25@certik.com>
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

> 1. btrfs: zstd: fix lost wakeup when waiting for a workspace
>    (CVE-2026-98079), adapted to the global zstd workspace manager
>    used by 6.1.y.
> 2. tipc: Dont send random pad bytes in RESET/ACTIVATE messages
>    (CVE-2026-98097), adapted to the three-argument strscpy().

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
