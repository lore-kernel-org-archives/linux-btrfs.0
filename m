Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567277;
	b=yTHZBJUNGHGSxmSNDyESrYMpw4YCXHoIHLW93HsVu5lHbOjWJPDsavBWu8TraqBRqjfd
	 HwDuHbDPd+Db6C+AFYazkWFmV6n2XTw3tXtAB6/y8tBNYhr7DGGOzI58DkAhC3sYCooMy
	 NX7upX6Gy+K9YrQwzFvfm2VtpTuQoNxrPb49YZlsZizhfPDUAGBQoJMsAh5HwVZEWX2c1
	 IbOVFtn0rz/F6abmJdU1sJPpat91fRRqVYSD4iE9HkRzaoMuIsZ36buRkqeLyPyW1wNWh
	 CqqRsOtvuPrLHcvQZwJgfeJnC2GNjndsZ3LoIkaD09HY5puLZr0o0UHfYkjjZBBUtnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567277;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eIZFvLK458PpW+EWTQxQJhsrlGWnUJwe5rd+3H29ptg=;
	b=YliX1yrihPyMQs8e89z2WXhdHFdSLRuUkUDUXlNQsRia6VevQx5PDG2iktQgIz/LVf6E
	 +ORU/PMhdbxTnbX4hEW5cu4dM1Npttu80pdwPElXvl9erFpDVuE+jRmzi22IHC2rJHJyj
	 BOeG2w4qo9arp3kUyqRgL18UDwTv2pK7wmJKNS6X9MDgpFmy66U5Xq2Zd3tzIJ8jnrE9s
	 raebFmSHPT3stgxzQL70hSM98Q9ZGEDmnmeFugIDpj7Yk7dIHVk5OZqPns8w5s+dJSn6m
	 xKLTGGCvS/OdzAM5nUo6A+ufPWM3vbXS728IrfKbuWtxNTZKdz/dqmOyJiP2tyt5hWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w3Vr5Nq9;
	arc=none smtp.remote-ip=95.215.58.147
Received: from out-147.mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13453606A31F
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 18:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13453606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w3Vr5Nq9
X-Envelope-To: linux-btrfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4E17x7O6XqKPZKGUcGI5fHOxncDlk5vrqsKTxVyjkLo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798567275; v=1; x=1799172075;
 b=w3Vr5Nq9V5rvmeq0TSB0iGHG7eVE9r1TG4Zt2xVnFHGMhpbF+CtEFYJYW53NYidWar6QCgg1
 HSqTN6xL3TTaEOVl0Bnw/coCP8IJgBkKLPAjoVZ3z31h0VsmQxkligRWkBBVY/0HaVfsDVUCkx4
 iY9mPfJAOjN9mf9ss/xCdYrQ=
X-Envelope-To: linux-btrfs@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 7caa1a5e61bea27a;
	Tue, 29 Dec 2026 18:01:14 +0000
X-Mizu-Trace-ID: 7caa1a5e61bea27a
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Hugh Dickins <hughd@google.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Byungchul Park <byungchul@sk.com>,
	Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>,
	Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>,
	Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios except hugetlb
Date: Tue, 29 Dec 2026 10:01:06 -0800
Message-ID: <20261229180107.906818-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
References: 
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

On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:

> PG_folio is used to mark every page of a rmappable folio, except hugetlb
> folios. hugetlb folios have their own rmap handling code, so PG_folio is
> not set to keep the code separate from normal rmap code.
> 
> For PG_folio accessors, only PageFolio() and __SetPageFolio() are added,
> since PG_folio is only set at folio allocation/initialization time and
> cleared via ->flags.f directly when the folio is freed to buddy. For folio,
> folio_test_rmappable() is added instead of folio_test_folio() to avoid
> confusion.
> 
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: David Hildenbrand <david@kernel.org>
> To: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>  mm/huge_memory.c           |  1 +
>  mm/internal.h              | 11 +++++++++--
>  3 files changed, 31 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 0da1f1ec2e230..0abc933fdb45b 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -101,7 +101,7 @@ enum pageflags {
>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>  	PG_arch_1,
>  	PG_reserved,
> -	PG_folio,		/* Do not use: reserved for folio identification */
> +	PG_folio,		/* Page belongs to an rmappable folio */
>  	PG_private_2,		/* If pagecache, has fs aux data */
>  	PG_reclaim,		/* To be reclaimed asap */
>  	PG_swapbacked,		/* Page is backed by RAM/swap */
> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>  
> +/*
> + * PG_folio is set on every page of a non-hugetlb rmappable folio at folio
> + * allocation/initialization and cleared when freed to buddy allocator.
> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
> + */
> +static __always_inline bool PageFolio(const struct page *page)
> +{
> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
> +}
> +
> +static __always_inline void __SetPageFolio(struct page *page)
> +{
> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
> +}
> +
> +static __always_inline bool folio_test_rmappable(const struct folio *folio)
> +{
> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE));
> +}
> +
>  /*
>   * Private page markings that may be used by the filesystem that owns the page
>   * for its own purposes.
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
>  		 */
>  		new_flags.f |= data_race(folio->flags.f) &
>  				((1L << PG_referenced) |
> +				 (1L << PG_folio) |
>  				 (1L << PG_swapbacked) |
>  				 (1L << PG_swapcache) |
>  				 (1L << PG_mlocked) |
> diff --git a/mm/internal.h b/mm/internal.h
> index 23c6b6d19b6af..eba5cff203763 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(struct page *page)
>  {
>  	struct folio *folio = (struct folio *)page;
>  
> -	if (folio && folio_test_large(folio))
> -		folio_set_large_rmappable(folio);
> +	if (folio) {
> +		int i;
> +
> +		for (i = 0; i < folio_nr_pages(folio); i++)
> +			__SetPageFolio(folio_page(folio, i));

Hello Zi!

Do we need this on tail pages already? As far as I can see, the functional
checks all use folio_test_rmappable(), which only looks at the head page.
Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test tail
pages. Could marking just the head avoid the +47% on unzeroed order-9
alloc+put, and the second set of vmemmap templates in patch 16?
The DEBUG_VM checks would then have to test only the head instead of the
first and last mapped page, and fsdax could mark all pages at memmap init,
as you already plan.

Thanks,
Usama

> +
> +		if (folio_test_large(folio))
> +			folio_set_large_rmappable(folio);
> +	}
>  	return folio;
>  }
>  
> 
> -- 
> 2.53.0
> 
> 
