Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638407;
	b=zlIyvkxLfQoJ/ka3pF2ktmlz8Wa6pzdU33g85piPN9nl95q7La4+iIV6sfCzoJStKNU0
	 D+rqGiOV3QJYaH29AFRGr4BjIPbgWUUI9inoBi8X5Rq0r2lWMfruvNV9yJ1mB4NbGrv7G
	 6FQRylAqgZQbHUhCoNahtjrxJnTsRhxhI06C716hAe3iCsEWaasVNr31SkXUmz7M1xi6T
	 NVNgYLluE7bReBHx2fC9s9dsrZP47PaSrhbzdzFeMw3PWA2XWVH/FQs/oivQtkhMmIom4
	 J+mju/R1w7KHjFqrb4bPe5IVoZZG23VupYeMk7pJ7RUKW9AcPlFAV4vd1tAelZiMWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638407;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tx5HefpTyqB2QXHQOImn6YmNQcBZdwp1nUFq7teEtd4=;
	b=qa8OWBepMCiaPL6CAmCkC+oWkpr2KLBdLew9ox1wPZfcIX6gQGQciGW7nyR6LZUMjguV
	 usZpLJD4VeUO/MC3skxlx42U+2Ky4xR/u/r4LxXEcN8/gNGrWwcwY//U2KIeM0V8SY6I/
	 InuMt7Jd00t3ptyhuC8zfCZ19XQgDnFLf+803TGHV1lULcaMJHirrMiaMimnr7cnFdF75
	 OTXO509LKjCeb845WqlYJwliAXMGQwawQAue8AZ4elaXSdS39aCTHrtliHI9l9Vd1qwnA
	 lV99b5Cy5YsPQcp9i0RFl9MfyEIVRyaRwzNibT3zyYrjublVcL/bVyCKBD+LoZTTlYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+LtXZN4;
	arc=none smtp.remote-ip=95.215.58.114
Received: from out-114.mta1.migadu.com (out-114.mta1.migadu.com [95.215.58.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94419606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 13:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94419606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+LtXZN4
X-Envelope-To: linux-btrfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mkAroKt09AoP6AXKcOEjhgrA5ZaTjE8bnEzh2O892ZA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798638402; v=1; x=1799243202;
 b=U+LtXZN4/qNTf9GFEPLo6K/KMPo0Vzf1x2WAPgOsswYlPogXYmG1d0QpyD2WQzcp2YgUUwfv
 RlZVlYnxBnKj7+qaZljR4SopCWLZtD+64ZkYNgbBBFmndZzDV6tNCC11AHEpXnIepmV8vKfnh9R
 2jHr6H+nHYJfWzhjk1vsR3kg=
X-Envelope-To: linux-btrfs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3f179e37773266a;
	Wed, 30 Dec 2026 13:46:42 +0000
X-Mizu-Trace-ID: e3f179e37773266a
X-Migadu-Flow: FLOW_OUT
Message-ID: <a2739dcb-4d32-4f48-b7f1-69d807807f8e@linux.dev>
Date: Wed, 30 Dec 2026 13:46:40 +0000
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
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261229180107.906818-1-usama.arif@linux.dev>
 <EE247620-6B5E-4419-A219-1EEB0A80AD0A@nvidia.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <EE247620-6B5E-4419-A219-1EEB0A80AD0A@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 29/12/2026 10:19, Zi Yan wrote:
> On 29 Dec 2026, at 13:01, Usama Arif wrote:
> 
>> On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:
>>
>>> PG_folio is used to mark every page of a rmappable folio, except hugetlb
>>> folios. hugetlb folios have their own rmap handling code, so PG_folio is
>>> not set to keep the code separate from normal rmap code.
>>>
>>> For PG_folio accessors, only PageFolio() and __SetPageFolio() are added,
>>> since PG_folio is only set at folio allocation/initialization time and
>>> cleared via ->flags.f directly when the folio is freed to buddy. For folio,
>>> folio_test_rmappable() is added instead of folio_test_folio() to avoid
>>> confusion.
>>>
>>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>>> To: David Hildenbrand <david@kernel.org>
>>> To: Zi Yan <ziy@nvidia.com>
>>> To: Andrew Morton <akpm@linux-foundation.org>
>>> Cc: "Liam R. Howlett" <liam@infradead.org>
>>> Cc: Vlastimil Babka <vbabka@kernel.org>
>>> Cc: Mike Rapoport <rppt@kernel.org>
>>> Cc: Suren Baghdasaryan <surenb@google.com>
>>> Cc: Michal Hocko <mhocko@suse.com>
>>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>>> Cc: Nico Pache <nico.pache@linux.dev>
>>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>>> Cc: Dev Jain <dev.jain@arm.com>
>>> Cc: Barry Song <baohua@kernel.org>
>>> Cc: Lance Yang <lance.yang@linux.dev>
>>> Cc: Usama Arif <usama.arif@linux.dev>
>>> Cc: Kiryl Shutsemau <kas@kernel.org>
>>> Cc: linux-mm@kvack.org
>>> Cc: linux-kernel@vger.kernel.org
>>> ---
>>>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>>>  mm/huge_memory.c           |  1 +
>>>  mm/internal.h              | 11 +++++++++--
>>>  3 files changed, 31 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>>> index 0da1f1ec2e230..0abc933fdb45b 100644
>>> --- a/include/linux/page-flags.h
>>> +++ b/include/linux/page-flags.h
>>> @@ -101,7 +101,7 @@ enum pageflags {
>>>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>>>  	PG_arch_1,
>>>  	PG_reserved,
>>> -	PG_folio,		/* Do not use: reserved for folio identification */
>>> +	PG_folio,		/* Page belongs to an rmappable folio */
>>>  	PG_private_2,		/* If pagecache, has fs aux data */
>>>  	PG_reclaim,		/* To be reclaimed asap */
>>>  	PG_swapbacked,		/* Page is backed by RAM/swap */
>>> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>
>>> +/*
>>> + * PG_folio is set on every page of a non-hugetlb rmappable folio at folio
>>> + * allocation/initialization and cleared when freed to buddy allocator.
>>> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
>>> + */
>>> +static __always_inline bool PageFolio(const struct page *page)
>>> +{
>>> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
>>> +}
>>> +
>>> +static __always_inline void __SetPageFolio(struct page *page)
>>> +{
>>> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
>>> +}
>>> +
>>> +static __always_inline bool folio_test_rmappable(const struct folio *folio)
>>> +{
>>> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE));
>>> +}
>>> +
>>>  /*
>>>   * Private page markings that may be used by the filesystem that owns the page
>>>   * for its own purposes.
>>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
>>> --- a/mm/huge_memory.c
>>> +++ b/mm/huge_memory.c
>>> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
>>>  		 */
>>>  		new_flags.f |= data_race(folio->flags.f) &
>>>  				((1L << PG_referenced) |
>>> +				 (1L << PG_folio) |
>>>  				 (1L << PG_swapbacked) |
>>>  				 (1L << PG_swapcache) |
>>>  				 (1L << PG_mlocked) |
>>> diff --git a/mm/internal.h b/mm/internal.h
>>> index 23c6b6d19b6af..eba5cff203763 100644
>>> --- a/mm/internal.h
>>> +++ b/mm/internal.h
>>> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(struct page *page)
>>>  {
>>>  	struct folio *folio = (struct folio *)page;
>>>
>>> -	if (folio && folio_test_large(folio))
>>> -		folio_set_large_rmappable(folio);
>>> +	if (folio) {
>>> +		int i;
>>> +
>>> +		for (i = 0; i < folio_nr_pages(folio); i++)
>>> +			__SetPageFolio(folio_page(folio, i));
>>
>> Hello Zi!
>>
>> Do we need this on tail pages already? As far as I can see, the functional
> 
> Yes. This paves the road to memdesc where each page’s memdesc will have
> the page’s type. For folios, pages within a folio will have a folio page
> type (to be precise, willy’s memdesc has file folio and anon folio and
> hugetlb might be hugetlb folio).
> 
> After this patchset, the plan is to make page_folio() to return NULL
> for non-rmappable pages, so a per-page flag is needed.
> 
>> checks all use folio_test_rmappable(), which only looks at the head page.
>> Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test tail
>> pages. Could marking just the head avoid the +47% on unzeroed order-9
>> alloc+put, and the second set of vmemmap templates in patch 16?
> 
> This is the performance cost of the folio page identification,
> but in reality, I am not sure when a folio will be allocated without zeroing.
> So the cost might not be visible.
> 

Page cache readahead, khugepaged and THP migration all do, although the I/O
or the copy probably hides most of it (I havent measured).

> If you have a better idea on how to reduce the overhead and keep the per-page
> identification, I would love to incorporate it into the patchset.


The prep_compound_tail() idea from your cover letter works well. I tried it
with a new ALLOC_ flag passed from the folio allocators to prep_new_page(),
diff below. Allocating an order-9 folio without zeroing (batches of 128, in a
VM) takes 578 ns before PG_folio, 1128 ns with this series, and 683 ns with
the diff. Order-0 and order-4 don't change. Maybe this could be folded into
this series instead of doing it later? (I have added the diff I used at the
end to test, generated by claude)

> 
>> The DEBUG_VM checks would then have to test only the head instead of the
>> first and last mapped page, and fsdax could mark all pages at memmap init,
>> as you already plan.
> 
> 
> 
>>> +
>>> +		if (folio_test_large(folio))
>>> +			folio_set_large_rmappable(folio);
>>> +	}
>>>  	return folio;
>>>  }
>>>
>>>
>>> -- 
>>> 2.53.0
>>>
>>>
> 
> 
> Best Regards,
> Yan, Zi


diff --git a/mm/compaction.c b/mm/compaction.c
index 571ab64177ba..b413dcac5559 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1888,16 +1888,17 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
 	dst = (struct folio *)freepage;
 
 	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
-	if (order)
-		prep_compound_page(&dst->page, order);
 	cc->nr_freepages -= 1 << order;
 	cc->nr_migratepages -= 1 << order;
 
 	if (page_has_movable_ops(&src->page)) {
+		if (order)
+			prep_compound_page(&dst->page, order);
 		set_page_refcounted(&dst->page);
 		return page_folio(&dst->page);
 	}
 
+	prep_rmappable_page(&dst->page, order);
 	return page_rmappable_folio_unfreeze(&dst->page);
 }
 
diff --git a/mm/internal.h b/mm/internal.h
index ea70b01a1d1b..68874dd4fda0 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -840,17 +840,19 @@ static inline struct folio *page_rmappable_folio(struct page *page)
 }
 
 /*
- * Turn a freshly allocated, fully prepared page that is still frozen
- * (refcount 0) into a rmappable folio with a refcount of 1. The folio is
- * set up before it is unfrozen: speculative references (e.g., GUP-fast)
+ * Turn a freshly allocated page that is still frozen (refcount 0) and already
+ * has PG_folio set into a rmappable folio with a refcount of 1. PG_folio must
+ * be set before the folio is unfrozen: speculative references (e.g., GUP-fast)
  * can succeed as soon as the refcount is 1.
  */
 static inline struct folio *page_rmappable_folio_unfreeze(struct page *page)
 {
-	struct folio *folio = page_rmappable_folio(page);
+	struct folio *folio = (struct folio *)page;
 
-	if (folio)
+	if (folio) {
+		VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
 		folio_ref_unfreeze(folio, 1);
+	}
 	return folio;
 }
 
@@ -884,6 +886,15 @@ static inline void prep_compound_tail(struct page *tail,
 }
 
 void __prep_compound_page(struct page *page, unsigned int order);
+void __prep_rmappable_page(struct page *page, unsigned int order);
+
+/* Prepare a page of any order as a rmappable folio, with PG_folio set. */
+static inline void prep_rmappable_page(struct page *page, unsigned int order)
+{
+	__SetPageFolio(page);
+	if (order)
+		__prep_rmappable_page(page, order);
+}
 
 #if defined CONFIG_COMPACTION || defined CONFIG_CMA
 
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index dba9cd5958e2..cecbf1627298 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -2497,7 +2497,8 @@ bool mempolicy_in_oom_domain(struct task_struct *tsk,
 }
 
 static struct page *alloc_pages_preferred_many(gfp_t gfp, unsigned int order,
-						int nid, nodemask_t *nodemask)
+						int nid, nodemask_t *nodemask,
+						unsigned int alloc_flags)
 {
 	struct page *page;
 	gfp_t preferred_gfp;
@@ -2511,10 +2512,10 @@ static struct page *alloc_pages_preferred_many(gfp_t gfp, unsigned int order,
 	preferred_gfp = gfp | __GFP_NOWARN;
 	preferred_gfp &= ~(__GFP_DIRECT_RECLAIM | __GFP_NOFAIL);
 	page = __alloc_frozen_pages_noprof(preferred_gfp, order, nid, nodemask,
-					   ALLOC_DEFAULT);
+					   alloc_flags);
 	if (!page)
 		page = __alloc_frozen_pages_noprof(gfp, order, nid, NULL,
-						   ALLOC_DEFAULT);
+						   alloc_flags);
 
 	return page;
 }
@@ -2526,11 +2527,13 @@ static struct page *alloc_pages_preferred_many(gfp_t gfp, unsigned int order,
  * @pol: Pointer to the NUMA mempolicy.
  * @ilx: Index for interleave mempolicy (also distinguishes alloc_pages()).
  * @nid: Preferred node (usually numa_node_id() but @mpol may override it).
+ * @alloc_flags: ALLOC_DEFAULT, or ALLOC_RMAPPABLE for a rmappable folio.
  *
  * Return: The page on success or NULL if allocation fails.
  */
 static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
-		struct mempolicy *pol, pgoff_t ilx, int nid)
+		struct mempolicy *pol, pgoff_t ilx, int nid,
+		unsigned int alloc_flags)
 {
 	nodemask_t *nodemask;
 	struct page *page;
@@ -2538,7 +2541,8 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 	nodemask = policy_nodemask(gfp, pol, ilx, &nid);
 
 	if (pol->mode == MPOL_PREFERRED_MANY)
-		return alloc_pages_preferred_many(gfp, order, nid, nodemask);
+		return alloc_pages_preferred_many(gfp, order, nid, nodemask,
+						  alloc_flags);
 
 	if (IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE) &&
 	    /* filter "hugepage" allocation, unless from alloc_pages() */
@@ -2562,7 +2566,7 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 			 */
 			page = __alloc_frozen_pages_noprof(
 				gfp | __GFP_THISNODE | __GFP_NORETRY, order,
-				nid, NULL, ALLOC_DEFAULT);
+				nid, NULL, alloc_flags);
 			if (page || !(gfp & __GFP_DIRECT_RECLAIM))
 				return page;
 			/*
@@ -2574,7 +2578,7 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		}
 	}
 
-	page = __alloc_frozen_pages_noprof(gfp, order, nid, nodemask, ALLOC_DEFAULT);
+	page = __alloc_frozen_pages_noprof(gfp, order, nid, nodemask, alloc_flags);
 
 	if (unlikely(pol->mode == MPOL_INTERLEAVE ||
 		     pol->mode == MPOL_WEIGHTED_INTERLEAVE) && page) {
@@ -2594,7 +2598,7 @@ struct folio *folio_alloc_mpol_noprof(gfp_t gfp, unsigned int order,
 		struct mempolicy *pol, pgoff_t ilx, int nid)
 {
 	struct page *page = alloc_pages_mpol(gfp | __GFP_COMP, order, pol,
-			ilx, nid);
+			ilx, nid, ALLOC_RMAPPABLE);
 
 	return page_rmappable_folio_unfreeze(page);
 }
@@ -2631,7 +2635,8 @@ struct folio *vma_alloc_folio_noprof(gfp_t gfp, int order, struct vm_area_struct
 }
 EXPORT_SYMBOL(vma_alloc_folio_noprof);
 
-struct page *alloc_frozen_pages_noprof(gfp_t gfp, unsigned order)
+static struct page *alloc_pages_task_policy(gfp_t gfp, unsigned int order,
+		unsigned int alloc_flags)
 {
 	struct mempolicy *pol = &default_policy;
 
@@ -2643,7 +2648,12 @@ struct page *alloc_frozen_pages_noprof(gfp_t gfp, unsigned order)
 		pol = get_task_policy(current);
 
 	return alloc_pages_mpol(gfp, order, pol, NO_INTERLEAVE_INDEX,
-				       numa_node_id());
+				numa_node_id(), alloc_flags);
+}
+
+struct page *alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order)
+{
+	return alloc_pages_task_policy(gfp, order, ALLOC_DEFAULT);
 }
 
 /**
@@ -2672,7 +2682,8 @@ EXPORT_SYMBOL(alloc_pages_noprof);
 
 struct folio *folio_alloc_noprof(gfp_t gfp, unsigned int order)
 {
-	struct page *page = alloc_frozen_pages_noprof(gfp | __GFP_COMP, order);
+	struct page *page = alloc_pages_task_policy(gfp | __GFP_COMP, order,
+						    ALLOC_RMAPPABLE);
 
 	return page_rmappable_folio_unfreeze(page);
 }
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index d62ce3f9a4e9..fbb70fe5ff55 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -716,6 +716,23 @@ void prep_compound_page(struct page *page, unsigned int order)
 	__prep_compound_page(page, order);
 }
 
+/*
+ * prep_compound_page() that also sets PG_folio on the tail pages, in one loop
+ * to walk the struct pages only once. Use prep_rmappable_page() instead.
+ */
+void __prep_rmappable_page(struct page *page, unsigned int order)
+{
+	int i;
+	int nr_pages = 1 << order;
+
+	__SetPageHead(page);
+	for (i = 1; i < nr_pages; i++) {
+		prep_compound_tail(page + i, page, order);
+		__SetPageFolio(page + i);
+	}
+	prep_compound_head(page, order);
+}
+
 static inline void set_buddy_order(struct page *page, unsigned int order)
 {
 	set_page_private(page, order);
@@ -1900,7 +1917,9 @@ static void prep_new_page(struct page *page, unsigned int order, gfp_t gfp_flags
 {
 	post_alloc_hook(page, order, gfp_flags, alloc_flags);
 
-	if (order && (gfp_flags & __GFP_COMP))
+	if (alloc_flags & ALLOC_RMAPPABLE)
+		prep_rmappable_page(page, order);
+	else if (order && (gfp_flags & __GFP_COMP))
 		prep_compound_page(page, order);
 
 	/*
@@ -5531,7 +5550,8 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order,
 	unsigned int zonelist_iter_cookie;
 
 	/* Other flags could be supported later if needed. */
-	if (WARN_ON(alloc_flags & ~(ALLOC_NOLOCK | ALLOC_NO_CODETAG)))
+	if (WARN_ON(alloc_flags & ~(ALLOC_NOLOCK | ALLOC_NO_CODETAG |
+				    ALLOC_RMAPPABLE)))
 		return NULL;
 
 	if (!alloc_order_allowed(gfp, order, alloc_flags))
@@ -5636,7 +5656,7 @@ struct folio *__folio_alloc_noprof(gfp_t gfp, unsigned int order, int preferred_
 		nodemask_t *nodemask)
 {
 	struct page *page = __alloc_frozen_pages_noprof(gfp | __GFP_COMP, order,
-					preferred_nid, nodemask, ALLOC_DEFAULT);
+					preferred_nid, nodemask, ALLOC_RMAPPABLE);
 
 	return page_rmappable_folio_unfreeze(page);
 }
@@ -5859,8 +5879,10 @@ struct page *alloc_folio_pages_exact_noprof(unsigned long nr_pages, gfp_t gfp)
 	for (last = page + nr_pages; last < page + (1UL << order); last++)
 		free_frozen_pages(last, 0);
 
-	for (unsigned long i = 0; i < nr_pages; i++)
+	for (unsigned long i = 0; i < nr_pages; i++) {
+		__SetPageFolio(page + i);
 		page_rmappable_folio_unfreeze(page + i);
+	}
 
 	return page;
 }
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 5a5a90907ec1..d4632e715074 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -57,6 +57,7 @@
  * alloc_tag_sub_check().
  */
 #define ALLOC_NO_CODETAG       0x1000
+#define ALLOC_RMAPPABLE	       0x2000 /* set PG_folio, needs __GFP_COMP */
 
 /* Flags that allow allocations below the min watermark. */
 #define ALLOC_RESERVES (ALLOC_MIN_RESERVE|ALLOC_HIGHATOMIC|ALLOC_OOM)



