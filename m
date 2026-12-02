Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204792;
	b=YUMgHIcl7yF3jOaoPydpS2Xu4Z7ROXPLUWokuFrBVALsjrvl8hpwHjvXhjrb9C+GmSzb
	 pl/1bn7lo/fBPygTY1cevCacCJY7w3OA5CQN/TNcw9yyC+wTmlM5K1n7WSZ9k74if1E6o
	 fds6st81nNlhutYXWTXd6AiQrJ7J3IvANP1kmzNJR5sP+a29cps0WTMoOx23G3rRdddNa
	 nnZJ6GMRNEnneLSkw9vzfwEvoOurtz6yXUh4+cn93vOiQ/ZywkGwAECOY1xYXBU5SymaO
	 PIf5KDC9by6PE9ay8ZqqFoU9ER+Paa44O9OpZbG3KaTOOXdXHzGuXEJmbVDdUKiEarQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204792;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pNWG15Tgu5fPfTLsyFVCDWLTHo4Za6LvIvcz7di1Ebg=;
	b=Ole0L2hinqi7R/jRNzpnY1iNCUea2UAM/grHox8qDNho8ZL/3Q+siPWUimN/DFnrDDxl
	 w35K9JK7g8tXnfR+UFE9zgPdPRxcUTh1XebEcBfvx/NcyNlv41ndXHqpMNmYNFDVm8Jzk
	 GKon0mFX09cAeZrWMiu61hw65qcSdT+sH4+7sAXMFQD4zvw885Epr9lzjly1wUlnm/AX6
	 srcgXwd26jqKnnc5w/BkZFBTooh6e/19JgQM+fQ47Em5bLW5hrzDqZ36L8AbctKGCuxMK
	 w6n3z2h+5U2H5VpzTA4st7JXQKJpdk0t1Po+lUc4He5Mu5JqkUUN6A7uYrhW4INFmhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPBCSHos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9146606A31A;
	Wed,  2 Dec 2026 09:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPBCSHos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACEB91F00893;
	Wed,  2 Dec 2026 09:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204792;
	bh=pNWG15Tgu5fPfTLsyFVCDWLTHo4Za6LvIvcz7di1Ebg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dPBCSHosj2EWdomVUCyyGk+b+p3+O7PIG2lGbFr4cToJvB3TmwOsdj7owO3jkPRpW
	 dgUUu17NpdfrygZ32NtSqTJcUIaShzfRL8CHN2Y7wVHwcXZqB38YWUCG8XOfaDv0Gf
	 8LFX42NhoVcpT5Ho9BY6B+5BAr9DAM/kYrLNPDcTSdCFhsBZcyQ1ZNOskwwBv4cLSh
	 wanP2PuZNGV/rsXqJBXPr+V7lyTgxbfpLuIJc2rdvO3Ap03zh+21uLAxkeKE/yo22U
	 Up6R32pjeEyNrQPlP/GdA5uBN2K9d7AYaw+kl4B0oph83oJXeFkPwPUaxtEiADlwIs
	 yca48OjnUvJXA==
Date: Wed, 2 Dec 2026 10:46:23 +0100
From: Christian Brauner <brauner@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Christoph Hellwig <hch@lst.de>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 3/7] mm, fs: handle memory.high overage in buffered
 reads and writes
Message-ID: <20261202-entgleisen-erlitt-seelenruhig-b2b94243cd9b@brauner>
References: <20261122024737.2741569-1-shakeel.butt@linux.dev>
 <20261122024737.2741569-4-shakeel.butt@linux.dev>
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
Content-Disposition: inline
In-Reply-To: <20261122024737.2741569-4-shakeel.butt@linux.dev>

On Sat, Nov 21, 2026 at 06:47:33PM -0800, Shakeel Butt wrote:
> Writers hold the inode's i_rwsem there, and dirty throttling already
> sleeps under it.
> +		/*
> +		 * A large write can charge a lot before the task returns to
> +		 * userspace. Handle memory.high overage here too.
> +		 */
> +		if (!(iter->flags & IOMAP_NOWAIT))
> +			mem_cgroup_over_high_throttle(high_gfp);

Seems fine to me. Christoph should take a look though.
