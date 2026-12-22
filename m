Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971520;
	b=3jDdjSshbrXBx2d75WKmhw4qwdAgxRmq7yTUPqblMOpD1PVRaRK+0OFGwvh5hB4ftixF
	 8koTdY8xVwa6GHmspd1s4ZOoFsUhoyqfYUaU2I9dckSkkrNxiAl7C1qt99hSpBQxjZ2Gy
	 qZIsqzRg0+6wZui+aUYI1XXsNwgVFkjzXOE4v/vFrWixpYaJ0qfd/1QOz5y4ftdxPe3P1
	 LjqETEjMe6rwHE0K0JFv3mAN0b7YaJpvbLFxEg4R13IJVqGd8QGatL/9L3ONSGjZfBAOO
	 a7amzLgSTOvD8YdBsFuoPsGdzpd4iUrUI9UdR5lAVJwz1om0rwblu0IuhdFfrtmUZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971520;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D/3vh9rNDvfTEqMmxsX9FaIVqORcuFRoNn+nbx1gIf8=;
	b=n5XqSl7vJxMUXT56ES9O1acLt6GzG8d/Fsh6tSMFcGPN8in9mbuNLRw16LPs+66e73ar
	 aU/rL1kpOyDnF3Vm6KvTKcCvUxpSc/0J6JLiPZG2b4NvwgSVK9EeEmMqcppp7Ox+f3ouS
	 ku0eZ/U/2MrA6ArDsTsy7qZk+av71R6NMjxvrokfn5ezsm9zPHO8me+tXOdg29maSDH+D
	 DWM9btZiwuSrE2t9aFeVlWCxdjkYX86p7NzMtm8RD1OwmfyN3HShPTDu2uvh2pnYr6p77
	 z/t47fWxdPOCg1CjC8sR6Paa/6ngu6xbXjWpFbs7MVNIb2k81KcCpPwjmTQqV6MtzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrCNo7sy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BF7606A31A;
	Tue, 22 Dec 2026 20:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrCNo7sy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 608251F000DA;
	Tue, 22 Dec 2026 20:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971520;
	bh=D/3vh9rNDvfTEqMmxsX9FaIVqORcuFRoNn+nbx1gIf8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OrCNo7syOwrU0vdHkvxL+m50HJwpTFniEP14Uf+pp91WFnF/Hyfmq072etAc6AOd9
	 Il49ea/WRW4lFKS73z/K8YctFt/xZoEH+hBqLvT9zTh083zdksN7hszs0ufv+xPYZG
	 09fv/Rufj75BsVoECgqhoLlyyjN31YCeiyHbDIAynysKTHo4VeyRG17Xl5kymn8htX
	 +cRxHRY52bzj1VctxZ9FCPmEmvMv8yaBNDIGDys5iGODOakyPeL4jnL27xfB+18EDG
	 3uoBaUjgMvCDdj7jnQCFEpwwR09dRtSdfKpkSI8t9tGZZ8CY1evP/ZPkcAvseIeyGB
	 l1djnST+9xDIA==
Date: Tue, 22 Dec 2026 10:31:59 -1000
Message-ID: <e151448509b02bacf3661be14d6539cf@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Christian Brauner <brauner@kernel.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>, David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/7] memcg: effective high limit that avoids isolation issues
In-Reply-To: <20261122024737.2741569-1-shakeel.butt@linux.dev>
References: <20261122024737.2741569-1-shakeel.butt@linux.dev>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello, Shakeel.

On Sat, Nov 21, 2026 at 06:47:30PM -0800, Shakeel Butt wrote:
> This series is a first step in rethinking the memcg high limit around
> isolation. It makes memory.high enforcement asynchronous (to
> allocation and charging) again and keeps it effective for large calls.
> The task handles the overage on return to userspace, and also inside
> the operations that can charge a lot in one call, where it holds no
> locks or only the locks of the file it works on:

I generally agree with the design. I'm not too familiar with the mm and fs
code that the hooks go into, so please read this with that in mind. Note
that sashiko found an issue in the filemap_read() hook in 3/7, which looks
valid AFAICS.

Thanks.

--
tejun
