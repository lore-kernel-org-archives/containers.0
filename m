Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008958;
	b=JD2u2t7SVxKo/jthcmVnHs9CLh+gTT3pL+0HfmaxsA6hg8cQH8LuszSnose8e8YtspPa
	 V5gJghHfQbVGqUN9kbSnuStjPDeVFzSwoflFpREqsqvaDLks1sGqeG24wSEbsy3VHYudG
	 VEKp3BUQqSZ04+WoC4kQi4aOwyM2ZSfX2Gl+5cabt6XEOzapsQR7Kr1ztpL0A+qDKAr9S
	 lUjc3CM+JExS4rBmIpI0yuDRoTtGRY1iZzLwcvEMMVKQq9VrX3BCRYNdiyMaNCXzX7S2O
	 ImFmMrgqXcKob/ahBXyYztGq5xDvWteCDunCI3tWuQ1StEyopEb/gZi9lmrYdJM7OGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
	b=Pm12+CQAqyZ4lVzBH1YAQOzjZhPkkBakwBsPKaCR7ZnADwf2rb3PM0bTP8gOIYmndKHk
	 nDgMw8RcrmM97vhyoeTJjmDR8hFVyv0oIWkvzVSnVTVfnoSfaZuiw42wRTqF52cCirKLn
	 KFzg6ffoI++xnbTYapzLl8lkIWwAHLGjyGLEpRb4/fePrNhQ01QgkDpMVDXCaTUkMswra
	 0z7ivfXqNUkBSl0L+em5DBUc6ROwgI3OPZl+beNDz4jTfdYwSw30Oo8z200tAfaLdM8TG
	 FP5rFmYRH2atIicG51BRW7VJJ49nspsyo18H/LNeEiFscPdf8nxnocB2lUC6QCT17Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6fZ4zk+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8500B606A325
	for <containers@lists.linux.dev>; Mon, 30 Nov 2026 03:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8500B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6fZ4zk+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5882155f8f.3
        for <containers@lists.linux.dev>; Sun, 29 Nov 2026 19:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008957; x=1796613757; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
        b=L6fZ4zk+FBV41+YFAD+rdNfK6JogEIjvm9Ksif/zKIGehswx6mhgCbEouuCajwsxRP
         4JBuupYJyru0rInwVKosMFnw6NQ0q0FXXCQwYc7G/ArCgQe1jM9lG/ZgOezl8FcOKoAM
         3Z3TN4G1+iqclQ/sBsbXpQTkWh8PzLZ4beVI/uf8IrktVk6467OWt0dmLuxLhhXNpQp2
         Om7YbDtA0NNfEhwDXetWeKmw4w6j+xQ42rorwPgmxmg+OZE+yghufakwPfB/EAjLsmjg
         GmeRnBPAG4ncjJLkpB4ze6qUTNSuJUMfr39IqItEG0jJJlAzyN6aKaWMJ/XN9kOG9jqe
         Xv+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008957; x=1796613757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0Uw5W+/AUzsrAmfEWBpLxIBGUpj+OGtVEd7PFCON5o=;
        b=1CyF6qgSL+qvX1JCUe46s5MMOXKA+KynYYt2LqmDp86KXt/vjSs8XkkFWJLsCVfEyr
         8/e4MCTIFAeYq9hXHsF99WLOhkODh3hTPLDIQDlEfMR6YsA56GHLZ1gV4MYdeBbR3lTh
         OwWa8hYErki7BDJt7PPClf/dTIsEyCKTKE02NmIvV4i3GSGPAoQu3shx2z7a9kFptwQU
         9IV+m0UtGyvI4ALvAaUCs2ei+piRRQynGhM/IBZYE7svnptCy5TYPjVU8NMiWPdydOU6
         I1XzuR2stE0mJ49yRXXiz1FxT8KAh7OxLLrMbWrO0g5ZJMmRFQOTnzjCW6aOOPI7prwM
         sd5g==
X-Forwarded-Encrypted: i=1; AL+hErH3kEfxvem7V8rczx9L7Ouft8g5xfpHUvD+Kh26q0rLXbeDC5zSrSKRPi+a+pBoAnatFig6Yi66RdYG@lists.linux.dev
X-Gm-Message-State: APuU4Z9mfIO9QrFoz5AeiT1ROEkqOOhubxCSYEyPSxH8MmY2AQEhw7Rn
	MePVz+Yij6z+SsrTieo9H0T7klskDlveCADUIOrYOwsko08iLLcWRg8V
X-Gm-Gg: AZFdTZc2gA13UPFRAg6Pc9RXDAcX8v/Jwg7R3jsKQm7fh690pFUPLZuF6eTK0BroXbA
	TCkO7Z6RsTGSQJe1QQ8EU6AXW9GRDQJIJLIx2YML6ucrHkGQDcQvjckLG9i7irJyUWlzohbDx5U
	aaR49Hxz2piYTg5BqWrXnfMY1pzR7cELhGI2pdyZTVoaKmyw1P+2AXOK2Y21WV8XGfepnqQJykF
	LPKVIfHXDsKM9xP+23AqZTZQYvA3ciRRrMs4S4MyY+sN1fk+r5N4CRr18gH/f0wHvXfr9NIrWlj
	CJHvzvkaKzr6gQRggqH8yqOQzOUDvevgyYTv5KsQmcfzRDmim+T3D28XrpD7WbmXhsX72RZcdTl
	PPphFpLhXBqky75arp2LK1ygtb6S+XOZo510Azphg4KAptiEQvg4JIfYFcVCuEsEihYVXlS0W8e
	6ju+Ld4tGXQixLim/P4Oh/6grIH2tpMzSJr1ybtzucb1731uD5b8V+tDsMH08ZbnULh3lS2Mc8V
	2zAuTj3xLmaSB7lrz1asyIrllhqgL0Gt/YB35hgpC+b3XyNkcqqAot6GO1IdJifY3heWL8xmaPi
	WodJLDRdj5k9e6VLiigrYjGnuQ==
X-Received: by 2002:a05:600c:4f10:b0:4a1:88de:9e8b with SMTP id 5b1f17b1804b1-4bb88807909mr712482085e9.5.1796008956584;
        Sun, 29 Nov 2026 19:22:36 -0800 (PST)
Received: from localhost ([212.73.77.104])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884911e3sm1102537545e9.6.2026.11.29.19.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 19:22:36 -0800 (PST)
From: Askar Safin <safinaskar@gmail.com>
To: jarkko@kernel.org
Cc: aleksa@amutable.com,
	alex@amutable.com,
	alexei.starovoitov@gmail.com,
	arnd@arndb.de,
	bpf@vger.kernel.org,
	brauner@kernel.org,
	containers@lists.linux.dev,
	corbet@lwn.net,
	dhowells@redhat.com,
	ebiggers@kernel.org,
	giuseppe@scrivano.org,
	hughd@google.com,
	jack@suse.cz,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	kees@kernel.org,
	kpsingh@kernel.org,
	lennart@poettering.net,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	luto@amacapital.net,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	safinaskar@gmail.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	viro@zeniv.linux.org.uk,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v7 00/26] userland: Userland containers
Date: Mon, 30 Nov 2026 06:22:22 +0300
Message-ID: <20261130032222.3688140-1-safinaskar@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <awqkft-e6Tbj7dbJ@kernel.org>
References: <awqkft-e6Tbj7dbJ@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Jarkko Sakkinen <jarkko@kernel.org>:
> We all have things that I like but let's talk about facts instead.

Let me clarify: I don't mean that we necessary need to have
embyotic state. I meant that we should not have time window, when
we execute code of container manager and in the same time we are
already inside container. This can be achieved by different ways, such
as embryotic state or (somehow) by atomic fork+exec.

Every time I say I like embryotic state I really mean that I want
any kind of mechanism, which prevents that window.

When I first learned about fork+exec in UNIX, I thought that this is
very ugly design. Later I learned that this is needed to adjust
state before exec, for example, opening and closing descriptors, etc.

So I started to believe that fork+exec is clever design.

But then I have read "A fork() in the road"
( https://www.microsoft.com/en-us/research/wp-content/uploads/2019/04/fork-hotos19.pdf )
(disclaimer: this article comes from Microsoft)
and I changed my opinion.

Now I again believe that fork+exec is bad design. This is UNIX legacy.

Proper design should be what authors of this article proposing. Here is
text from that article:

> While a spawnlike API is preferred for most instances of starting a new
> program, for full generality it requires a flag, parameter, or
> helper function controlling every possible aspect of process
> state. It is infeasible for a single OS API to give complete
> control over the initial state of a new process. In Unix today,
> the only fallback for advanced use-cases remains code executed after fork, but clean-slate designs [e.g., 40, 43] have
> demonstrated an alternative model where system calls that
> modify per-process state are not constrained to merely the
> current process, but rather can manipulate any process to
> which the caller has access. This yields the flexibility and
> orthogonality of the fork/exec model, without most of its
> drawbacks: a new process starts as an empty address space,
> and an advanced user may manipulate it in a piecemeal fashion, populating its address-space and kernel context prior to
> execution, without needing to clone the parent nor run code
> in the context of the child. ExOS [43] implemented fork in
> user-mode atop such a primitive. Retrofitting cross-process
> APIs into Unix seems at first glance challenging, but may
> also be productive for future research.

I totally agree with this. And this is exactly what Bacik proposes.

Note: I don't mean that I agree with Bacik's design fully.
I just want to point out that I agree with his embryo design.
I also have a lot of objections to his patchset, you can see my answers to
his patchset.

Bacik wrote in cover letter (about existing containers):
> and a task can be half way between two sets of
> namespaces at any given moment, which is where a depressing number of
> our bugs come from.

He meant here set of namespaces of container manager and set of namespaces
of container itself.

And I agree. We should not have that half-state. And this is why
we should have embryotic state.

There already were a lot of attempts to finally fix fork+exec. Namely:
- https://lwn.net/Articles/908268/ (Introducing io_uring_spawn)
- https://lore.kernel.org/all/20241209234316.4132786-1-krisman@suse.de/
- https://lore.kernel.org/all/20260528095235.2491226-1-me@linux.beauty/
- https://lore.kernel.org/all/cover.1784204592.git.me@linux.beauty/

> CVE-2019-5736 was also not a sibling process racing the pre-execve
> window: it happened inside execve() itself via binfmt_script resolving
> container-controlled #!/proc/self/exe.

Okay, my mistake here.

> CLONE_INTO_USERLAND rejects CLONE_VM, CLONE_FILES, CLONE_FS, and
> CLONE_SIGHAND, keeps exec_state->user_ns in the caller's outer user
> namespace, and resets exec_state->dumpable to suid_dumpable (0) when
> installing userland->user_ns. Until execve(), ptrace_may_access() checks
> CAP_SYS_PTRACE against the outer user_ns, so processes inside the
> userland cannot ptrace the child or access /proc/<pid>/{exe,mem,fd}.

All this sounds like kludges, instead of proper design, i. e. embryos.

> I mean just saying but wwanting an embryonic task state in Linux is
> backwards architecturally for any possible topic.

We should break free from UNIX legacy.

Please, read this: https://prog21.dadgum.com/74.html .
Especially this part:

> Enough time has passed since the silly days of crazed Linux advocacy
> that I'm comfortable pointing out the three reasons Unix makes sense:
>
> 1. It works.
> 2. It's reliable.
> 3. It stays constant.
>
> But don't--do not--ever, make the mistake of those benefits being a reason
> to use Unix as a basis for your technical or design aesthetic. <...>
> Use Unix-like systems because of the three benefits above, and
> simultaneously realize that it's a crusty old system from a bygone era.
> If you put it up on a pedestal as a thing of beauty, you lose all hope
> of breaking away from a sadly outdated programmer aesthetic.

Next.

> The build phase on struct userland (USERLAND_INIT, before any task
> exists) lets clone3(CLONE_INTO_USERLAND) stay an atomic copy_process()
> step and execve() stay as it is.
>
> It fully lives in the *pre-existing syscall paths*".

Did you actually read Bacik's patchset? Know your enemy! :)

His changes to clone and exec codepaths are susprisiongly small, too.
"copy_process" stays. Changes to "copy_process" are minimal.

In his patchset we first do full-blown kernel_clone. The most
significant change is that new process has no (userspace) MM.
But it has kernel stack and can execute kernel code.
New task immediately starts executing kernel code (just as kernel
threads usually do). Then it calls kernel_execve and executes userspace
binary. Everything is very similar to user-mode-helpers.

So effectively (in Bacik's patchset) we keep usual fork and exec code paths. We just do not
execute parent userspace code between fork and exec.

Also, "It fully lives in the *pre-existing syscall paths*" is not
necessary something good. We should not be afraid of making big changes.

Also, I just asked Claude about your fork and exec implementation,
and it found a bug in your exec design:

> One exception: if the process has no read permission on the binary,
> would_dump() [during execve] moves bprm->user_ns up through parent namespaces
> until it reaches one that is privileged over the file.
> In that case exec_state->user_ns after exec can still be an outer namespace,
> and dumpable stays at suid_dumpable.

-- 
Askar Safin
