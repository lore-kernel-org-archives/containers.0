Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489809;
	b=4rfZpbuLQpuROY4CC/Q5Ru7dBhSA77GqmIbjgJlRsve1qgZhXlzUPnp/K3EKLkuBGriU
	 Gmh9QqwkJZA73TnwnhviaDL8iu0qFk2R3elrEJy5I44zTb3NOhVEfIM6FKd43VMbe97Ix
	 2uF3b0zfK9IkPLzulPMyu5LIO76ER00JeGuJ9TNAPC1SnGgsCRzeEcJSrVuznTH3Tnqis
	 Vz8ncpfDUZbHbjc5J7xJx2qgPjlQ33aHeSCsARYmKOGSH8p5FwAu3u/p2q1OltQgz1+34
	 Ik+jzKj9mInNUAkKbCKXFSUQA6mfXjDKMTF5x4WLbuKXVoB5RyuO3Lwh0BLZvMZizXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489809;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pM7fAyd08hLjRtvfX1cxPpWOpKXkRoi3X998fxR+7Ho=;
	b=OLLbktthAJII1Ok9xFIu/FN6NnF5lWOLTsO/U7z8w7WWF+ml7FKzJkXVhjKFjWfO3oPG
	 RDn9IWX5qCM11Onv4+3Zs6+6pTvB2QJ6TuGdM9YX8pjMNlGYfNIylv4yD+q+82x8rLleQ
	 4B+8uJho923YzWq+FedV4fb/Cbl0GRb2KKDHEQHG0hwDGhw7/hJqe1nG7TxIylEPmen5C
	 QhpKxggx+5UN3gfG0DFyJRK/83+uCAZJj9YBkif8+b0wnHGA6p/0frWnjK+mIIgEIl8oq
	 /wjGU/C8yGcRfI6MaN0205p2eplBh/9wRKVvjyO/3ClTKndLxKplEuzo+uKstSpbDhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE4Dqy76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C8ED2606A31F;
	Sat,  5 Dec 2026 16:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE4Dqy76
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7D4281F0092B;
	Sat,  5 Dec 2026 16:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796489809;
	bh=pM7fAyd08hLjRtvfX1cxPpWOpKXkRoi3X998fxR+7Ho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NE4Dqy76rZKIkHSileniyQfZEf5BlB+wWvH2M5vcGZRHWDXD/LXa5rw99bNAKdKyd
	 VixPYbZeqv66uxWyNT48kWukS2RSQdhGxWlxp6cMQMtYT5j+llX53lbqjL/T6whc1k
	 9LrXQw10zSiY54SNRXbApTAxuBdyZX6nkQ54Jj4SZwjUaHQlMEbWOk28oDtW03daWJ
	 TSLCSjKZMol4Iy85gEZuvPsVPkX1vyeXhkqEiRjqYikJv07KPEY/1bXg4CzJHT1Vh6
	 Qj5wohjfGK3b8m9r+/lFtUo/WG3VZWu/u52JYDZpjQWJjTtiVeSdhgfs019/pFf2bq
	 szU4JxGhhVjNw==
Date: Sat, 5 Dec 2026 18:56:45 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v10 00/28] runfd: Staged namespace execution
Message-ID: <axRCTbaneaPNOEBz@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>

On Sat, Dec 05, 2026 at 05:26:05AM +0200, Jarkko Sakkinen wrote:
 > v10:
> - Reduced to *SINGLE* new syscall.
> - Rename nsexec_open() to runfd() and update the related interface names.
> - Replace userns_set_idmap() with the NS_SET_IDMAP ioctl on the user
>   namespace descriptor.
> - Drop the in-tree nsexec selftests and package the standalone ucells
>   runner in the Buildroot runfd image.
> - Include the runfd kernel-doc in the userspace API manual and register
>   the ioctl range in a separate patch.

LSM pollution is the next potential target of redundancy now that
syscall pollution has been fully addressed.

At least these are low-hanging fruit:

1. security_runfd_free() is redundant against namespace_free().
2. security_runfd_share() should be replaced a shared hook with
   Landlock, which already contains an equal hook.

I'll address this and then I don't know i.e., need to see first 
how LSM surface appears after these updates.

My goal is to squeeze this patch set around 2000 LOC but not
sure if that is possible :-) A realistic bet would be something
like 2300 LOC of added complexity but let's see how this goes.

Br, Jarkko
