Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015423;
	b=ZYD+V63rOsKmOcjf35NJwMLwJFzeMzZZnyObeSYKlR2BmjkuzGcx335YKbHxoq8FDKvw
	 By7RctvHqADWdw66wR8HeUuTLub3Wmyu24qTvvzKttF9YLnM8XkoUonD6sMN5C/KZxMTl
	 pAnrIQWq5rNZzZyC8CpMCewHpe/+FdgZTAO2Fu/WNClgMdrmUacrj9kLVPOwOvB+oiDjs
	 YO7jf4RYDpiz+XQyZffEAFl4dJnU0FEg7ObW5mhl9Fpv1FDaAdVk+oy6oAombIwdRcfdk
	 pISJ1DpoTshfVtn456UefmCsqpam4zGozAPU6hchiRHEAQJ3AwkIEiFUA85hyNAtgWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t+r0/pVvtKYjRKmlLaOb5lA0s+i51fK3OR3E1/8oQBg=;
	b=G2dAIPgQ+/9kHLJ45nEupiJiG8gG8KNaw84EPYCswYg3mNq8Km+YelbKtyW2JPwiKD/d
	 MezcBXuQ4fCHJWt1MVwoAnVjwjZuiLDJLqiK2TIXWO7NvKHqibO62Ck8R3ltPg91N5zHX
	 4YNmTwftSEkGAp8vgrW2J4vp343wlR8p6W8mG0eq4cRAy2tPjUTwifdpVa8ZWT5GNc9CL
	 NglannZVoPU0O7KK8xYXKyCwchEBFNv/awdnIqIuIusT069BabQ8KwStXmQEfKkOtnGSf
	 GMQfAW9K1obY+Sx/ZH/iieD/XfpP2V7KMPB+rvZlPLAxo6+GYWd+yrIsJUWiJO0FG7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooWFPtnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7983606A329;
	Fri, 11 Dec 2026 18:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooWFPtnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9ED01F01562;
	Fri, 11 Dec 2026 18:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015423;
	bh=t+r0/pVvtKYjRKmlLaOb5lA0s+i51fK3OR3E1/8oQBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ooWFPtnQXSopfOiJAFmfuDvlCdiSbabJTMFC1ff4+x2YxRXhF+UivfR1ddC4ZwD2W
	 i2k0UvLiGRydlGfY/PFxgi+zsy9xxX+soH0e8+7dZ+Xd7QH/gpChHrxvboAONeXvVl
	 Wgz+mwUQGGeJHOAio+qH/fs6Y4Nbf8rqJEwVAZf55G1e5Tt6tB2w1YxAH5E4kZVvwh
	 B/Cf8p26suM1aTZ/vYG3ZHptxLmYcKjFEVjd0w21nc66RYPnyLWlNyvN5ukYFBCOW5
	 6xUFw/oQr4KzeX/Jn3VAbZaDsoqUlqBskTnArbRCtDq4ZrgsKHPc8vBtRklg8YqsNC
	 g0NKvryyGua8w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y v2] btrfs: ensure no dirty metadata is written back for an fs with errors
Date: Fri, 11 Dec 2026 13:56:33 -0500
Message-ID: <2026-12-11-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-btrfs-meta-61-v2-v2-1-166de6924ea5@certik.com>
References: <20261211-btrfs-meta-61-v2-v2-1-166de6924ea5@certik.com>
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

> [PATCH 6.1.y v2] btrfs: ensure no dirty metadata is written back for an fs with errors
>
> commit 2618849f31e7cf51fadd4a5242458501a6d5b315 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
