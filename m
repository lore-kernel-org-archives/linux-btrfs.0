Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101811;
	b=JZsbvdP/QvIxreJ1NF3Hj61ZwMPWVFiSnn6gRfkm5diOYpL483nPX/FSE+aHFO1stxt+
	 X5BmShhJRbwF4blSDkkd7xrq4bfG+pmZutM67URfxW1WtQxfRq59l61OOiz66qHrA9ZMR
	 X39TGZbDG8HADY2F4GGuhCVXBEfO7yKEMD2ZXO8pIAJS9eRk2I4S8PkMTZt2PJLdUppyn
	 PplcIkEFmsfZMM1LpiKkOWU6J0geLqTa7HQ0bM+yUYEVDeLNblOq0qMT06B6jS7J1dig5
	 0qcUjm/VH6wbK1OTDARdApXEyibjMHYrgYbXfQchvAQ096BNFLkfRHG69jahImlVp+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101811;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mZKnxGohL9JbXPMZDFssWGkObbfou52oViEqi9lO+W0=;
	b=pkLfIiYK+0zBesLk0U579J1g8b4RIxVFH95ivmdWAj3Sw52JK58S0WAiJBhh4+LD6KtI
	 W/XehrxK+RvbQ8HDAg6ThxRhXEHDGrjXq57I6huOaOC9bdrI5neJRZlA7oVgdbIdA+5CN
	 iLhkinvKSR0ORtojCACLXcp1SZpKPqDQrNqBWORRvI6KOEKIH3M5B0YvmlHXMm4CE+wHR
	 Fms/42Vxjijem5dDh7JD3vmXL8C/nNgbeg/9KGytvNldJObgmZfo0zURn8SJABw7lETLP
	 blyq9FNKhrTYJ8h1VXwWw00a7cYl5gx6s0dtsYd/5QLq6OtggW+oIlE2jVoxs6IhwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPXQHvD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE105606A327
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 05:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPXQHvD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7AB1F00893;
	Tue,  1 Dec 2026 05:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101810;
	bh=mZKnxGohL9JbXPMZDFssWGkObbfou52oViEqi9lO+W0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SPXQHvD461bu8yhaNRNc4nKPmV71PMHQv54ckcsh5B1ZSxvo3li3birzybUsrKin8
	 11z92+Zwrb8ZM7sq/F1fjOwuSkOrqfmXDQ/qpV9R+VlUamWU2nHIH/ncvYKHyFHJIF
	 2ZMkip/0N/o8iJ/xOH05MYW9bWqeVS3LbSNjgaByw6Xsua1tbelD5TBFkrDykOX1VM
	 DvZASbutv0LLiQEfu/msyRAPbhojuamKIoWm34ga5Z5oEOgZIhXMLeWwAZhgWqa/rh
	 mvVvBuTUOU+i7QWaebcCFwdgXabNvj9hHTKLITdmYTWtTgIkizsDKdaEabT6Q8cjix
	 ro9l8H6eO72cg==
Message-ID: <93164703-7e24-4a14-bf5e-f357792736c2@kernel.org>
Date: Tue, 1 Dec 2026 14:10:07 +0900
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] btrfs-progs: check: detect and repair exhausted
 zoned active zones
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, Naohiro Aota <naohiro.aota@wdc.com>,
 David Sterba <dsterba@suse.com>, Dongjiang Zhu <zhudongjiang@fygo.io>,
 Mark Korenberg <socketpair@gmail.com>
References: <20261130105617.1297578-1-johannes.thumshirn@wdc.com>
 <20261130105617.1297578-5-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261130105617.1297578-5-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 19:56, Johannes Thumshirn wrote:
> Kernels before "btrfs: zoned: don't release active zone reservations
> for conventional zones" can leave all active zones to data. The first
> transaction commit after mount then can't activate a metadata
> block-group and aborts with -EAGAIN.
> 
> Report when the active zones in use exceed the kernel's limit minus its
> metadata reservation. With --repair, finish the fullest single profile
> data zones until it fits again, plus one zone for the relocation
> block-group.
> 
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

[...]

> +	max_active = btrfs_get_max_active_zones(dev);
> +	for (int i = 0; i < zinfo->nr_zones; i++)
> +		nactive += zone_is_active(&zinfo->zones[i]);
> +
> +	if (nactive > max_active)
> +		return 0;

Suoer confused here... You detected that there are more active zones than the
device reported limit and just exit? Is the condition reversed here?

-- 
Damien Le Moal
Western Digital Research
